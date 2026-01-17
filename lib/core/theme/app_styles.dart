import 'package:auth_app/core/theme/app_color.dart';
import 'package:flutter/widgets.dart';

abstract class AppStyles {
  static TextStyle styleBold = const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
     color: AppColors.basicColor,
  );
  static TextStyle styleGreyRegular = const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
     color: AppColors.greyColor,
  );
  static TextStyle styleBlackRegular = const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
     color: AppColors.basicColor,
  );
  static TextStyle styleMedium12 = const TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.greyColor
  );
  }