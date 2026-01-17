// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:auth_app/core/theme/app_color.dart';

void customShowDialog(
  BuildContext context,
  String message, {
  bool isError = true,
  Duration duration = const Duration(seconds: 2),
}) {
  if (ModalRoute.of(context)?.isCurrent != true) return;

  showDialog(
    context: context,
    barrierDismissible: false, 
    builder: (context) => Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: isError ? AppColors.redColor : AppColors.greenColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
    ),
  );

  Future.delayed(duration, () {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  });
}
