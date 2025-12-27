import 'package:flutter/material.dart';

class Toast {
  static bool showLoading = false;
  static void showToast(BuildContext context, String? message) {
    if (showLoading) return;
    showLoading = true;
    Future.delayed(Duration(seconds: 3), () {
      showLoading = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        width: 180,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(40),
        ),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 3),
        content: Text(message ?? "加载成功", textAlign: TextAlign.center),
      ),
    );
  }
}
