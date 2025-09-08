import 'package:flutter/material.dart';

class AppColors {
  // Couleurs du drapeau centrafricain (toujours fixes)
  static const Color primaryBlue = Color(0xFF003F7F);
  static const Color secondaryYellow = Color(0xFFFFCD00);
  static const Color accentRed = Color(0xFFCE1126);
  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color forestGreen = Color(0xFF00A651);
  
  // Variantes
  static const Color lightBlue = Color(0xFF4A90E2);
  static const Color darkBlue = Color(0xFF002B5C);
  
  // UI Colors - Light Mode
  static const Color backgroundLight = Color(0xFFF8F9FA);
  static const Color cardBackgroundLight = Color(0xFFFFFFFF);
  static const Color textPrimaryLight = Color(0xFF1A1A1A);
  static const Color textSecondaryLight = Color(0xFF666666);
  static const Color textLightLight = Color(0xFF999999);
  static const Color borderLight = Color(0xFFE5E5E5);
  static const Color dividerLight = Color(0xFFF0F0F0);
  
  // UI Colors - Dark Mode
  static const Color backgroundDark = Color(0xFF121212);
  static const Color cardBackgroundDark = Color(0xFF1F1F1F);
  static const Color textPrimaryDark = Color(0xFFE5E5E5);
  static const Color textSecondaryDark = Color(0xFFB3B3B3);
  static const Color textLightDark = Color(0xFF8A8A8A);
  static const Color borderDark = Color(0xFF333333);
  static const Color dividerDark = Color(0xFF2A2A2A);
  
  // Status Colors (adaptés pour dark mode)
  static const Color success = Color(0xFF28A745);
  static const Color successDark = Color(0xFF34D058);
  static const Color warning = Color(0xFFFFC107);
  static const Color warningDark = Color(0xFFFFD93D);
  static const Color error = Color(0xFFDC3545);
  static const Color errorDark = Color(0xFFF85149);
  static const Color info = Color(0xFF17A2B8);
  static const Color infoDark = Color(0xFF58A6FF);
  
  // Méthodes pour obtenir les couleurs selon le thème
  static Color background(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark 
        ? backgroundDark 
        : backgroundLight;
  }
  
  static Color cardBackground(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark 
        ? cardBackgroundDark 
        : cardBackgroundLight;
  }
  
  static Color textPrimary(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark 
        ? textPrimaryDark 
        : textPrimaryLight;
  }
  
  static Color textSecondary(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark 
        ? textSecondaryDark 
        : textSecondaryLight;
  }
  
  static Color textLight(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark 
        ? textLightDark 
        : textLightLight;
  }
  
  static Color border(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark 
        ? borderDark 
        : borderLight;
  }
  
  static Color divider(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark 
        ? dividerDark 
        : dividerLight;
  }
  
  static Color successColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark 
        ? successDark 
        : success;
  }
  
  static Color warningColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark 
        ? warningDark 
        : warning;
  }
  
  static Color errorColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark 
        ? errorDark 
        : error;
  }
  
  static Color infoColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark 
        ? infoDark 
        : info;
  }
  
  // Couleurs statiques (rétrocompatibilité)
  static const Color background = backgroundLight;
  static const Color cardBackground = cardBackgroundLight;
  static const Color textPrimary = textPrimaryLight;
  static const Color textSecondary = textSecondaryLight;
  static const Color textLight = textLightLight;
  static const Color border = borderLight;
  static const Color divider = dividerLight;
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryBlue, lightBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient headerGradient = LinearGradient(
    colors: [primaryBlue, darkBlue],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      primaryColor: AppColors.primaryBlue,
      scaffoldBackgroundColor: AppColors.background,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: AppColors.pureWhite,
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        color: AppColors.cardBackground,
        elevation: 2,
        shadowColor: AppColors.primaryBlue.withValues(alpha: 0.1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryBlue,
          foregroundColor: AppColors.pureWhite,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        headlineMedium: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        titleLarge: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
        bodyLarge: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 16,
        ),
        bodyMedium: TextStyle(
          color: AppColors.textSecondary,
          fontSize: 14,
        ),
        bodySmall: TextStyle(
          color: AppColors.textLight,
          fontSize: 12,
        ),
      ),
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryBlue,
        primary: AppColors.primaryBlue,
        secondary: AppColors.secondaryYellow,
        tertiary: AppColors.accentRed,
        surface: AppColors.cardBackground,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: AppColors.lightBlue,
      scaffoldBackgroundColor: AppColors.backgroundDark,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: AppColors.pureWhite,
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        color: AppColors.cardBackgroundDark,
        elevation: 4,
        shadowColor: AppColors.primaryBlue.withValues(alpha: 0.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryBlue,
          foregroundColor: AppColors.pureWhite,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          color: AppColors.textPrimaryDark,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        headlineMedium: TextStyle(
          color: AppColors.textPrimaryDark,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        titleLarge: TextStyle(
          color: AppColors.textPrimaryDark,
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
        bodyLarge: TextStyle(
          color: AppColors.textPrimaryDark,
          fontSize: 16,
        ),
        bodyMedium: TextStyle(
          color: AppColors.textSecondaryDark,
          fontSize: 14,
        ),
        bodySmall: TextStyle(
          color: AppColors.textLightDark,
          fontSize: 12,
        ),
      ),
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryBlue,
        brightness: Brightness.dark,
        primary: AppColors.lightBlue,
        secondary: AppColors.secondaryYellow,
        tertiary: AppColors.accentRed,
        surface: AppColors.cardBackgroundDark,
        background: AppColors.backgroundDark,
      ),
      inputDecorationTheme: InputDecorationTheme(
        fillColor: AppColors.cardBackgroundDark,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.borderDark),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.borderDark),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.primaryBlue),
        ),
      ),
      dividerColor: AppColors.dividerDark,
      dialogTheme: DialogTheme(
        backgroundColor: AppColors.cardBackgroundDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: AppColors.cardBackgroundDark,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
      ),
    );
  }
}
