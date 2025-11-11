import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppStyles {
  // Heading Styles
  static const TextStyle heading1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    letterSpacing: -0.5,
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static const TextStyle heading3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static const TextStyle heading4 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  // Body Styles
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );

  // Card Styles
  static const TextStyle cardTitle = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.4,
  );

  static const TextStyle cardAmount = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: AppColors.primary,
    letterSpacing: -0.5,
  );

  static const TextStyle cardAmountLarge = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  // Navigation Styles
  static const TextStyle navLabel = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w500,
  );

  // Badge Styles
  static const TextStyle badgeText = TextStyle(
    color: AppColors.white,
    fontSize: 10,
    fontWeight: FontWeight.w700,
  );

  // Chart Styles
  static const TextStyle chartMonth = TextStyle(
    fontSize: 12,
    color: AppColors.textPrimary,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle chartLabel = TextStyle(
    fontSize: 14,
    color: AppColors.textSecondary,
    fontWeight: FontWeight.w500,
  );

  // Button Styles
  static const TextStyle buttonLabel = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.2,
  );

  static TextStyle periodButtonText(bool isSelected) => TextStyle(
        color: isSelected ? AppColors.white : AppColors.textSecondary,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
        fontSize: 14,
      );

  static TextStyle navText(bool isSelected) => TextStyle(
        color: isSelected ? AppColors.primaryDark : AppColors.textTertiary,
        fontSize: 10,
        fontWeight: FontWeight.w500,
      );

  // Box Decorations
  static BoxDecoration cardDecoration = BoxDecoration(
    color: AppColors.white,
    borderRadius: BorderRadius.circular(16),
    boxShadow: [
      BoxShadow(
        color: AppColors.shadow,
        blurRadius: 12,
        offset: const Offset(0, 4),
      ),
    ],
  );

  static BoxDecoration borderedCardDecoration = BoxDecoration(
    color: AppColors.white,
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: AppColors.border, width: 1.5),
  );

  static BoxDecoration chartContainerDecoration = BoxDecoration(
    color: AppColors.white,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: AppColors.border, width: 1.5),
  );

  static BoxDecoration bottomNavDecoration = BoxDecoration(
    color: AppColors.white,
    borderRadius: BorderRadius.only(
        topLeft: Radius.circular(20), topRight: Radius.circular(20)),
    boxShadow: [
      BoxShadow(
        color: AppColors.shadow,
        blurRadius: 8,
        offset: const Offset(0, -2),
      ),
    ],
  );

  static BoxDecoration periodSelectorDecoration = BoxDecoration(
    color: AppColors.background,
    borderRadius: BorderRadius.circular(14),
  );

  static BoxDecoration featureIconDecoration(Color backgroundColor) =>
      BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
      );

  static BoxDecoration headerIconDecoration = BoxDecoration(
    color: AppColors.primaryLight.withOpacity(0.4),
    borderRadius: BorderRadius.circular(12),
  );

  static BoxDecoration avatarDecoration = BoxDecoration(
    shape: BoxShape.circle,
    border: Border.all(color: AppColors.white.withOpacity(0.5), width: 2),
  );

  static BoxDecoration badgeDecoration = BoxDecoration(
    color: AppColors.primary,
    borderRadius: BorderRadius.circular(12),
  );

  // Gradient
  static const LinearGradient homeGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [AppColors.primary, AppColors.primary, AppColors.white],
    stops: [0.0, 0.28, 0.28],
  );
}
