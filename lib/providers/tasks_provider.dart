import 'package:flutter_riverpod/legacy.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import '../models/task_model.dart';

final tasksProvider = StateNotifierProvider<TasksNotifier, List<TaskModel>>((
  ref,
) {
  return TasksNotifier();
});

class TasksNotifier extends StateNotifier<List<TaskModel>> {
  final _tasksBox = Hive.box<TaskModel>('tasks');
  final _dbRef = FirebaseDatabase.instance.ref().child('tasks');

  TasksNotifier() : super([]) {
    _loadLocalTasks();
  }

  void _loadLocalTasks() {
    state = _tasksBox.values.toList().cast<TaskModel>();
  }

  Future<void> addTask(String title) async {
    final newTask = TaskModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
    );
    await _tasksBox.put(newTask.id, newTask);
    state = [...state, newTask];
    _syncToFirebase(newTask);
  }

  Future<void> toggleTask(String id, {Function(String)? onToggle}) async {
    final task = _tasksBox.get(id);
    if (task != null) {
      task.isCompleted = !task.isCompleted;
      await task.save();
      state = [
        for (final t in state)
          if (t.id == id) task else t,
      ];
      _syncToFirebase(task);
      if (onToggle != null) {
        onToggle(task.isCompleted ? "Task complete." : "Task uncompleted.");
      }
    }
  }

  Future<void> deleteTask(String id) async {
    await _tasksBox.delete(id);
    state = state.where((t) => t.id != id).toList();
    _deleteFromFirebase(id);
  }

  void _syncToFirebase(TaskModel task) {
    try {
      _dbRef.child(task.id).set(task.toJson());
    } catch (e) {
      debugPrint("Failed to sync to Firebase: $e");
    }
  }

  void _deleteFromFirebase(String id) {
    try {
      _dbRef.child(id).remove();
    } catch (e) {
      debugPrint("Failed to delete from Firebase: $e");
    }
  }
}
