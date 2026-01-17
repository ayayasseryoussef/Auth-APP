import 'package:auth_app/core/theme/app_color.dart';
import 'package:auth_app/core/theme/app_styles.dart';
import 'package:flutter/material.dart';


class AppTheme {
  Color primaryColor = AppColors.primaryColor;
  static ThemeData get lightTheme {
    return ThemeData(
        brightness: Brightness.light,
        primaryColor: AppColors.primaryColor,
        scaffoldBackgroundColor: AppColors.lightColor,
        
        textTheme: TextTheme(
          //display fonts
          displayLarge: AppStyles.styleBold
              .copyWith(color: AppColors.primaryColor),
          displayMedium: AppStyles.styleBold
              .copyWith(color: AppColors.primaryColor),
          displaySmall: AppStyles.styleMedium12
              .copyWith(color: AppColors.primaryColor),
          //headLine fonts
          headlineLarge: AppStyles.styleBold
              .copyWith(color: AppColors.basicColor),
          headlineMedium: AppStyles.styleGreyRegular
              .copyWith(color: AppColors.basicColor),
          headlineSmall: AppStyles.styleMedium12
              .copyWith(color: AppColors.basicColor),
          // titles fonts
          titleLarge: AppStyles.styleMedium12
              .copyWith(color: AppColors.basicColor),
          titleMedium: AppStyles.styleBold
              .copyWith(color: AppColors.basicColor),
          titleSmall: AppStyles.styleMedium12
              .copyWith(color: AppColors.basicColor),

          // body fonts
          bodyLarge:
              AppStyles.styleGreyRegular.copyWith(color: AppColors.greyColor),
          bodyMedium: AppStyles.styleBold,
          bodySmall: AppStyles.styleGreyRegular,
          //labels fonts
          labelLarge: AppStyles.styleMedium12
              .copyWith(color: AppColors.basicColor),
          labelMedium: AppStyles.styleMedium12,
          labelSmall: AppStyles.styleBold,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
            foregroundColor: AppColors.lightColor,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: AppColors.lightColor,
          selectedItemColor: AppColors.primaryColor,
          unselectedItemColor: Color(0xffF4F3FD),
        ),
        inputDecorationTheme: InputDecorationTheme(
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.primaryColor, width: 2),
          ),
          enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),

            borderSide: const BorderSide(color: AppColors.greyColor),
          ),
          labelStyle: const TextStyle(color: AppColors.primaryColor),
        ),
        colorScheme: ColorScheme.fromSeed(
            brightness: Brightness.light,
            seedColor: AppColors.primaryColor,
            primary: AppColors.primaryColor,
            secondary: AppColors.lightColor)
);
  }
}
