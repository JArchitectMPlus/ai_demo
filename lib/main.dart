import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'screens/home_screen.dart';
import 'constants.dart';

void main() {
  runApp(const PGATourSuperstoreApp());
}

class PGATourSuperstoreApp extends StatelessWidget {
  const PGATourSuperstoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(1920, 1080), // Desktop design size
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'PGA Tour Superstore',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.primaryBlue,
              brightness: Brightness.light,
            ),
            fontFamily: 'Roboto',
            appBarTheme: const AppBarTheme(
              backgroundColor: AppColors.white,
              elevation: 0,
              iconTheme: IconThemeData(color: AppColors.darkGray),
              titleTextStyle: TextStyle(
                color: AppColors.darkGray,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                foregroundColor: AppColors.white,
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
            ),
            textTheme: const TextTheme(
              displayLarge: AppTextStyles.headingLarge,
              displayMedium: AppTextStyles.headingMedium,
              displaySmall: AppTextStyles.headingSmall,
              headlineMedium: AppTextStyles.subheading,
              bodyLarge: AppTextStyles.bodyText,
              bodyMedium: AppTextStyles.navText,
            ),
            useMaterial3: true,
          ),
          home: const HomeScreen(),
        );
      },
    );
  }
}
