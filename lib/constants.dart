import 'package:flutter/material.dart';

class AppColors {
  // Primary colors from the design
  static const Color primaryBlue = Color(0xFF1E88E5);
  static const Color darkBackground = Color(0xFF1A1A1A);
  static const Color lightGreen = Color(0xFF4CAF50);
  static const Color brightGreen = Color(0xFF7CB342);

  // Text colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color darkGray = Color(0xFF333333);
  static const Color mediumGray = Color(0xFF666666);
  static const Color lightGray = Color(0xFFCCCCCC);

  // Background colors
  static const Color backgroundColor = Color(0xFFF5F5F5);
  static const Color cardBackground = Color(0xFFFFFFFF);

  // Accent colors
  static const Color orangeAccent = Color(0xFFFF9800);
  static const Color redAccent = Color(0xFFE53935);
}

class AppImages {
  // Image URLs from Figma
  static const String heroBackgroundImage = "http://localhost:3845/assets/e4d06a5e76be0f3d17e82ff347dcf0c62b13e2cb.png";

  // High-quality golf lesson images for packages
  static const String adultLessonsImage = "https://images.unsplash.com/photo-1535131749006-b7f58c99034b?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80";
  static const String kidsLessonsImage = "https://images.unsplash.com/photo-1548013146-72479768bada?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80";
  static const String juniorsLessonsImage = "https://images.unsplash.com/photo-1593111774240-d529f12cf4bb?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80";
  static const String adultPackageImage = "https://images.unsplash.com/photo-1551698618-1dfe5d97d256?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80";

  // Footer scenic golf course image
  static const String footerGolfCourse = "https://images.unsplash.com/photo-1587174486073-ae5e5cec4689?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80";
}

class AppTextStyles {
  static const TextStyle headingLarge = TextStyle(
    fontSize: 48,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
    letterSpacing: 2.0,
  );

  static const TextStyle headingMedium = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.darkGray,
  );

  static const TextStyle headingSmall = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );

  static const TextStyle subheading = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.white,
    letterSpacing: 1.0,
  );

  static const TextStyle bodyText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.darkGray,
  );

  static const TextStyle buttonText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );

  static const TextStyle navText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.darkGray,
  );
}

class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
}