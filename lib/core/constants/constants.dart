import 'package:flutter/material.dart';

class AppConstants {
  static const String appName = 'TaskFlow Voice';
}

class AppColors {
  static const primary = 0xFF6200EE;
  static const secondary = 0xFF03DAC6;
  static const background = 0xFFF5F5F5;
  static const surface = 0xFFFFFFFF;
  static const error = 0xFFB00020;
  static const text = 0xFF000000;
  static const textLight = 0xFF757575;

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
    fontSize: 24.0,
    fontWeight: FontWeight.bold,
    color: AppColors.textColor,
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 20.0,
    fontWeight: FontWeight.w600,
    color: AppColors.textColor,
  );

  static const TextStyle body = TextStyle(
    fontSize: 16.0,
    fontWeight: FontWeight.normal,
    color: AppColors.textColor,
  );

  static const TextStyle bodyLight = TextStyle(
    fontSize: 14.0,
    fontWeight: FontWeight.normal,
    color: AppColors.textLightColor,
  );
}
