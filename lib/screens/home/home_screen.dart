import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import '../../core/constants/constants.dart';
import '../../widgets/app_widgets.dart';
import '../../providers/tasks_provider.dart';
import '../../providers/audio_provider.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late stt.SpeechToText _speech;
  bool _isListening = false;
  String _text = '';

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
  }

  void _listen() async {
    if (!_isListening) {
      bool available = await _speech.initialize(
        onStatus: (val) {
          if (val == 'done' || val == 'notListening') {
            setState(() => _isListening = false);
            ref.read(audioStateProvider.notifier).setRecording(false);
            if (_text.isNotEmpty) {
              _processCommand(_text);
            }
          }
        },
        onError: (val) {
          setState(() => _isListening = false);
          ref.read(audioStateProvider.notifier).setRecording(false);
          // Sometimes browsers throw a quick error instead of timeout. We can catch it to be safe, but we should not interrupt the entire process if text was gathered.
          if (_text.isNotEmpty) {
            _processCommand(_text);
            return;
          }
          ref
              .read(audioStateProvider.notifier)
              .speak("Sorry, I didn't catch that.");
        },
      );
      if (available) {
        setState(() => _isListening = true);
        ref.read(audioStateProvider.notifier).setRecording(true);
        _text = ''; // Reset text upon fresh start

        _speech.listen(
          onResult: (val) {
            setState(() {
              // Appends to the captured text. The plugin might provide partial results, so we just capture whatever it has.
              _text = val.recognizedWords;
            });
            // Stop immediately if finalizing
            if (val.hasConfidenceRating &&
                val.confidence > 0 &&
                val.finalResult) {
              _speech.stop();
            }
          },
          listenMode: stt
              .ListenMode
              .dictation, // Try dictation mode for better continuous parsing
        );
      } else {
        ref
            .read(audioStateProvider.notifier)
            .speak("Microphone not available.");
      }
    } else {
      // Force end of listening
      _speech.stop();
      setState(() => _isListening = false);
      ref.read(audioStateProvider.notifier).setRecording(false);
      // Wait a tiny bit to allow any final onStatus/onResult callbacks to resolve before trying to parse the variable manually to avoid duplicate commands
      Future.delayed(const Duration(milliseconds: 500), () {
        if (_text.isNotEmpty) {
          _processCommand(_text);
        }
      });
    }
  }

  void _processCommand(String text) {
    if (text.isEmpty) return;

    final command = text;
    _text =
        ''; // immediately clear the cached variable so dupes aren't created by delayed stop signals.

    final lowerText = command.toLowerCase();

    // Natural Language Parsing
    if (lowerText.startsWith("delete ") || lowerText.startsWith("remove ")) {
      final taskTarget = lowerText
          .replaceFirst("delete ", "")
          .replaceFirst("remove ", "")
          .trim();
      _handleDeleteCommand(taskTarget);
    } else if (lowerText.startsWith("complete ") ||
        lowerText.startsWith("finish ")) {
      final taskTarget = lowerText
          .replaceFirst("complete ", "")
          .replaceFirst("finish ", "")
          .trim();
      _handleCompleteCommand(taskTarget);
    } else {
      ref.read(tasksProvider.notifier).addTask(text);
      ref.read(audioStateProvider.notifier).speak("Added $text to task list.");
    }

    _text = '';
  }

  void _handleDeleteCommand(String target) {
    final tasks = ref.read(tasksProvider);
    try {
      final task = tasks.firstWhere(
        (t) => t.title.toLowerCase().contains(target),
      );
      ref.read(tasksProvider.notifier).deleteTask(task.id);
      ref.read(audioStateProvider.notifier).speak("Deleted ${task.title}.");
    } catch (e) {
      ref
          .read(audioStateProvider.notifier)
          .speak("I couldn't find a task matching $target.");
    }
  }

  void _handleCompleteCommand(String target) {
    final tasks = ref.read(tasksProvider);
    try {
      final task = tasks.firstWhere(
        (t) => t.title.toLowerCase().contains(target) && !t.isCompleted,
      );
      ref
          .read(tasksProvider.notifier)
          .toggleTask(
            task.id,
            onToggle: (msg) => ref
                .read(audioStateProvider.notifier)
                .speak("Finished ${task.title}. Excellent work."),
          );
    } catch (e) {
      ref
          .read(audioStateProvider.notifier)
          .speak("I couldn't find an incomplete task matching $target.");
    }
  }

  @override
  Widget build(BuildContext context) {
    final tasks = ref.watch(tasksProvider);
    final audioState = ref.watch(audioStateProvider);

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.homeTitle)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.p16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('My Tasks', style: AppTextStyles.heading1),
              const SizedBox(height: AppSizes.p24),
              Expanded(
                child: tasks.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(AppSizes.p24),
                              decoration: BoxDecoration(
                                color: audioState.isRecording
                                    ? AppColors.errorColor.withOpacity(0.1)
                                    : AppColors.surfaceColor,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.mic_rounded,
                                size: AppSizes.iconLarge * 1.5,
                                color: audioState.isRecording
                                    ? AppColors.errorColor
                                    : AppColors.textLightColor,
                              ),
                            ),
                            const SizedBox(height: AppSizes.p24),
                            Text(
                              audioState.isRecording
                                  ? 'Listening...'
                                  : AppStrings.noTasks,
                              style: AppTextStyles.bodyLight,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        itemCount: tasks.length,
                        physics: const BouncingScrollPhysics(),
                        itemBuilder: (context, index) {
                          final task = tasks[index];
                          return AppCard(
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: AppSizes.p16,
                                vertical: AppSizes.p4,
                              ),
                              title: Text(
                                task.title,
                                style: task.isCompleted
                                    ? AppTextStyles.body.copyWith(
                                        decoration: TextDecoration.lineThrough,
                                        color: AppColors.textLightColor,
                                      )
                                    : AppTextStyles.body,
                              ),
                              leading: Transform.scale(
                                scale: 1.2,
                                child: Checkbox(
                                  value: task.isCompleted,
                                  activeColor: AppColors.primaryColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  side: BorderSide(
                                    color: AppColors.textLightColor.withOpacity(
                                      0.5,
                                    ),
                                    width: 1.5,
                                  ),
                                  onChanged: (_) {
                                    ref
                                        .read(tasksProvider.notifier)
                                        .toggleTask(
                                          task.id,
                                          onToggle: (msg) => ref
                                              .read(audioStateProvider.notifier)
                                              .speak(
                                                "Finished ${task.title}. Excellent work.",
                                              ),
                                        );
                                  },
                                ),
                              ),
                              onLongPress: () {
                                ref
                                    .read(tasksProvider.notifier)
                                    .deleteTask(task.id);
                              },
                            ),
                          );
                        },
                      ),
              ),
              const SizedBox(height: AppSizes.p16),
              GestureDetector(
                onTap: _listen,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.symmetric(vertical: AppSizes.p16),
                  decoration: BoxDecoration(
                    color: _isListening
                        ? AppColors.errorColor
                        : AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(AppSizes.r24),
                    boxShadow: [
                      BoxShadow(
                        color:
                            (_isListening
                                    ? AppColors.errorColor
                                    : AppColors.primaryColor)
                                .withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      _isListening ? 'Stop Listening' : AppStrings.tapToSpeak,
                      style: AppTextStyles.heading2.copyWith(
                        color: AppColors.surfaceColor,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSizes.p8),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Fallback manual entry
          showDialog(
            context: context,
            builder: (context) {
              final controller = TextEditingController();
              return AlertDialog(
                title: const Text('Add Task'),
                content: TextField(controller: controller),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                  TextButton(
                    onPressed: () {
                      if (controller.text.isNotEmpty) {
                        ref
                            .read(tasksProvider.notifier)
                            .addTask(controller.text);
                      }
                      Navigator.pop(context);
                    },
                    child: const Text('Add'),
                  ),
                ],
              );
            },
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
