import 'package:flutter/material.dart';
import 'core/theme/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TaskFlow Voice',
      theme: AppTheme.light,
      home: const Scaffold(
        body: Center(
          child: Text('TaskFlow'),
        ),
      ),
    );
  }
}
