import 'package:auth_app/core/theme/app_styles.dart';
import 'package:flutter/material.dart';

PreferredSizeWidget customAppBar(String title) {
  return AppBar(
    title: Text(title, style: AppStyles.styleBold),
    centerTitle: true,
  );
}
