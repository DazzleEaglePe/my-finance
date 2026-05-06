import 'package:flutter/material.dart';

class AppColors {
  // Primarios
  static const Color primary = Color(0xFF16A34A);
  static const Color primaryDark = Color(0xFF0F7A34);
  static const Color primaryLight = Color(0xFF74C69D);
  static const Color primarySoft = Color(0xFFDDF1E4);
  static const Color primaryUltraSoft = Color(0xFFECF7EF);

  // Neutros
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF475569);
  static const Color textTertiary = Color(0xFF64748B);
  static const Color border = Color(0xFFE2E8F0);
  static const Color backgroundScreen = Color(0xFFF5F7F6);
  static const Color backgroundSurface = Color(0xFFFFFFFF);

  // Semánticos
  static const Color success = Color(0xFF16A34A);
  static const Color pending = Color(0xFFF6C453);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF4DA3FF);
  static const Color workspace = Color(0xFF8B5CF6);
  static const Color neutral = Color(0xFF94A3B8);
}

class AppTextStyles {
  static const TextStyle display = TextStyle(
    fontSize: 32, fontWeight: FontWeight.w600, height: 1.2, color: AppColors.textPrimary,
  );
  static const TextStyle h1 = TextStyle(
    fontSize: 24, fontWeight: FontWeight.w600, height: 1.2, color: AppColors.textPrimary,
  );
  static const TextStyle h2 = TextStyle(
    fontSize: 20, fontWeight: FontWeight.w600, height: 1.3, color: AppColors.textPrimary,
  );
  static const TextStyle h3 = TextStyle(
    fontSize: 16, fontWeight: FontWeight.w600, height: 1.4, color: AppColors.textPrimary,
  );
  static const TextStyle body = TextStyle(
    fontSize: 14, fontWeight: FontWeight.w400, height: 1.5, color: AppColors.textPrimary,
  );
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14, fontWeight: FontWeight.w500, height: 1.5, color: AppColors.textPrimary,
  );
  static const TextStyle caption = TextStyle(
    fontSize: 12, fontWeight: FontWeight.w400, height: 1.4, color: AppColors.textSecondary,
  );
  static const TextStyle captionMedium = TextStyle(
    fontSize: 12, fontWeight: FontWeight.w500, height: 1.4, color: AppColors.textSecondary,
  );
  static const TextStyle button = TextStyle(
    fontSize: 14, fontWeight: FontWeight.w600, height: 1.0,
  );
  static const TextStyle amountLarge = TextStyle(
    fontSize: 28, fontWeight: FontWeight.w700, height: 1.2, color: AppColors.textPrimary,
  );
  static const TextStyle amountMedium = TextStyle(
    fontSize: 20, fontWeight: FontWeight.w700, height: 1.2, color: AppColors.textPrimary,
  );
}

class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double base = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;
}

class AppRadius {
  static const double input = 12;
  static const double cardSmall = 16;
  static const double card = 20;
  static const double modal = 24;
  static const double button = 12;
  static const double chip = 999;
}

class AppShadows {
  static const BoxShadow card = BoxShadow(
    color: Color(0x0F0F172A),
    blurRadius: 16,
    offset: Offset(0, 4),
  );
  static const BoxShadow floating = BoxShadow(
    color: Color(0x1A0F172A),
    blurRadius: 24,
    offset: Offset(0, 8),
  );
}
