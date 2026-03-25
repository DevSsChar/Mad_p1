import 'package:flutter/material.dart';

class AppConstants {
  static const String appName = 'TaskFlow Voice';
}

class AppColors {
  static const primary = 0xFF007AFF; // Apple-like blue
  static const secondary = 0xFF5AC8FA;
  static const background = 0xFFF2F2F7; // Apple grey background
  static const surface = 0xFFFFFFFF;
  static const error = 0xFFFF3B30; // Apple red
  static const text = 0xFF1C1C1E;
  static const textLight = 0xFF8E8E93;

  // Convert hex to Color object
  static const Color primaryColor = Color(primary);
  static const Color secondaryColor = Color(secondary);
  static const Color backgroundColor = Color(background);
  static const Color surfaceColor = Color(surface);
  static const Color errorColor = Color(error);
  static const Color textColor = Color(text);
  static const Color textLightColor = Color(textLight);
}

class AppSizes {
  static const p4 = 4.0;
  static const p8 = 8.0;
  static const p12 = 12.0;
  static const p16 = 16.0;
  static const p24 = 24.0;
  static const p32 = 32.0;

  static const r8 = 8.0;
  static const r12 = 12.0;
  static const r16 = 16.0;
  static const r24 = 24.0; // Added for larger rounded corners

  static const iconSmall = 20.0;
  static const iconMedium = 24.0;
  static const iconLarge = 32.0;
}

class AppStrings {
  static const homeTitle = 'TaskFlow Voice';
  static const addTask = 'Add Task';
  static const tapToSpeak = 'Tap to speak...';
  static const noTasks = 'No tasks yet. Tap the mic to add one!';
  static const statusActive = 'Active';
  static const statusCompleted = 'Completed';
}

class AppTextStyles {
  static const TextStyle heading1 = TextStyle(
    fontSize: 28.0,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    color: AppColors.textColor,
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 22.0,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.3,
    color: AppColors.textColor,
  );

  static const TextStyle body = TextStyle(
    fontSize: 17.0,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.2,
    color: AppColors.textColor,
  );

  static const TextStyle bodyLight = TextStyle(
    fontSize: 15.0,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.1,
    color: AppColors.textLightColor,
  );
}
