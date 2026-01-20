import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.light,
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: true,
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      filled: true,
      fillColor: Colors.grey.shade100,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    cardTheme: CardTheme(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
  );
  
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.dark,
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: true,
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      filled: true,
      fillColor: Colors.grey.shade800,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    cardTheme: CardTheme(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
  );
  
  static AppThemeData of(BuildContext context) {
    final theme = Theme.of(context);
    return AppThemeData.fromTheme(theme);
  }
}

class AppThemeData {
  final Color primaryColor;
  final Color secondaryColor;
  final Color backgroundColor;
  final Color surfaceColor;
  final Color errorColor;
  final Color onPrimaryColor;
  final Color onSecondaryColor;
  final Color onBackgroundColor;
  final Color onSurfaceColor;
  final Color onErrorColor;
  final Color hintColor;
  final Color outlineColor;
  
  final TextStyle? displayLarge;
  final TextStyle? displayMedium;
  final TextStyle? displaySmall;
  final TextStyle? headlineLarge;
  final TextStyle? headlineMedium;
  final TextStyle? headlineSmall;
  final TextStyle? titleLarge;
  final TextStyle? titleMedium;
  final TextStyle? titleSmall;
  final TextStyle? bodyLarge;
  final TextStyle? bodyMedium;
  final TextStyle? bodySmall;
  final TextStyle? labelLarge;
  final TextStyle? labelMedium;
  final TextStyle? labelSmall;
  
  AppThemeData({
    required this.primaryColor,
    required this.secondaryColor,
    required this.backgroundColor,
    required this.surfaceColor,
    required this.errorColor,
    required this.onPrimaryColor,
    required this.onSecondaryColor,
    required this.onBackgroundColor,
    required this.onSurfaceColor,
    required this.onErrorColor,
    required this.hintColor,
    required this.outlineColor,
    this.displayLarge,
    this.displayMedium,
    this.displaySmall,
    this.headlineLarge,
    this.headlineMedium,
    this.headlineSmall,
    this.titleLarge,
    this.titleMedium,
    this.titleSmall,
    this.bodyLarge,
    this.bodyMedium,
    this.bodySmall,
    this.labelLarge,
    this.labelMedium,
    this.labelSmall,
  });
  
  factory AppThemeData.fromTheme(ThemeData theme) {
    final colorScheme = theme.colorScheme;
    
    return AppThemeData(
      primaryColor: colorScheme.primary,
      secondaryColor: colorScheme.secondary,
      backgroundColor: colorScheme.background,
      surfaceColor: colorScheme.surface,
      errorColor: colorScheme.error,
      onPrimaryColor: colorScheme.onPrimary,
      onSecondaryColor: colorScheme.onSecondary,
      onBackgroundColor: colorScheme.onBackground,
      onSurfaceColor: colorScheme.onSurface,
      onErrorColor: colorScheme.onError,
      hintColor: colorScheme.onSurface.withOpacity(0.6),
      outlineColor: colorScheme.outline,
      displayLarge: theme.textTheme.displayLarge,
      displayMedium: theme.textTheme.displayMedium,
      displaySmall: theme.textTheme.displaySmall,
      headlineLarge: theme.textTheme.headlineLarge,
      headlineMedium: theme.textTheme.headlineMedium,
      headlineSmall: theme.textTheme.headlineSmall,
      titleLarge: theme.textTheme.titleLarge,
      titleMedium: theme.textTheme.titleMedium,
      titleSmall: theme.textTheme.titleSmall,
      bodyLarge: theme.textTheme.bodyLarge,
      bodyMedium: theme.textTheme.bodyMedium,
      bodySmall: theme.textTheme.bodySmall,
      labelLarge: theme.textTheme.labelLarge,
      labelMedium: theme.textTheme.labelMedium,
      labelSmall: theme.textTheme.labelSmall,
    );
  }
}