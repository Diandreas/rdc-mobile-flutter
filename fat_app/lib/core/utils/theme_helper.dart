import 'package:flutter/material.dart';
import '../constants/colors.dart';

/// Helper class pour faciliter l'utilisation des couleurs adaptatives
class ThemeHelper {
  
  /// Retourne la couleur de fond selon le thème
  static Color getBackgroundColor(BuildContext context) {
    return AppColors.background(context);
  }
  
  /// Retourne la couleur de fond des cartes selon le thème
  static Color getCardBackgroundColor(BuildContext context) {
    return AppColors.cardBackground(context);
  }
  
  /// Retourne la couleur de texte principale selon le thème
  static Color getTextPrimaryColor(BuildContext context) {
    return AppColors.textPrimary(context);
  }
  
  /// Retourne la couleur de texte secondaire selon le thème
  static Color getTextSecondaryColor(BuildContext context) {
    return AppColors.textSecondary(context);
  }
  
  /// Retourne la couleur de texte claire selon le thème
  static Color getTextLightColor(BuildContext context) {
    return AppColors.textLight(context);
  }
  
  /// Retourne la couleur de bordure selon le thème
  static Color getBorderColor(BuildContext context) {
    return AppColors.border(context);
  }
  
  /// Retourne la couleur de séparateur selon le thème
  static Color getDividerColor(BuildContext context) {
    return AppColors.divider(context);
  }
  
  /// Retourne la couleur de succès selon le thème
  static Color getSuccessColor(BuildContext context) {
    return AppColors.successColor(context);
  }
  
  /// Retourne la couleur d'avertissement selon le thème
  static Color getWarningColor(BuildContext context) {
    return AppColors.warningColor(context);
  }
  
  /// Retourne la couleur d'erreur selon le thème
  static Color getErrorColor(BuildContext context) {
    return AppColors.errorColor(context);
  }
  
  /// Retourne la couleur d'information selon le thème
  static Color getInfoColor(BuildContext context) {
    return AppColors.infoColor(context);
  }
  
  /// Vérifie si le thème actuel est sombre
  static bool isDarkMode(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }
  
  /// Retourne une couleur adaptée pour les overlays
  static Color getOverlayColor(BuildContext context, {double opacity = 0.1}) {
    return isDarkMode(context) 
        ? Colors.white.withOpacity(opacity)
        : Colors.black.withOpacity(opacity);
  }
  
  /// Retourne une couleur de shadow adaptée au thème
  static Color getShadowColor(BuildContext context, {Color? baseColor}) {
    final base = baseColor ?? AppColors.primaryBlue;
    return isDarkMode(context)
        ? base.withValues(alpha: 0.3)
        : base.withValues(alpha: 0.1);
  }
  
  /// Style de bouton adaptatif
  static ButtonStyle getAdaptiveButtonStyle(BuildContext context) {
    return ElevatedButton.styleFrom(
      backgroundColor: AppColors.primaryBlue,
      foregroundColor: AppColors.pureWhite,
      shadowColor: getShadowColor(context),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
  
  /// Style de carte adaptatif
  static BoxDecoration getAdaptiveCardDecoration(BuildContext context) {
    return BoxDecoration(
      color: getCardBackgroundColor(context),
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: getShadowColor(context),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }
  
  /// Style de container avec gradient adaptatif
  static BoxDecoration getAdaptiveGradientDecoration(BuildContext context) {
    return BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          AppColors.primaryBlue,
          isDarkMode(context) ? AppColors.darkBlue : AppColors.lightBlue,
        ],
      ),
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: getShadowColor(context, baseColor: AppColors.primaryBlue),
          blurRadius: 15,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }
  
  /// TextStyle adaptatif pour les titres
  static TextStyle getAdaptiveTitleStyle(BuildContext context) {
    return TextStyle(
      color: getTextPrimaryColor(context),
      fontSize: 18,
      fontWeight: FontWeight.bold,
    );
  }
  
  /// TextStyle adaptatif pour le corps de texte
  static TextStyle getAdaptiveBodyStyle(BuildContext context) {
    return TextStyle(
      color: getTextSecondaryColor(context),
      fontSize: 14,
      height: 1.5,
    );
  }
  
  /// TextStyle adaptatif pour le texte léger
  static TextStyle getAdaptiveLightStyle(BuildContext context) {
    return TextStyle(
      color: getTextLightColor(context),
      fontSize: 12,
    );
  }
}