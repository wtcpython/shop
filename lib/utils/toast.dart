import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:flutter/widgets.dart';

class Toast {
  static bool showLoading = false;
  static void showToast(BuildContext context, String? message) {
    if (showLoading) return;
    showLoading = true;
    Future.delayed(Duration(seconds: 3), () {
      showLoading = false;
    });
    AdaptiveSnackBar.show(
      context,
      message: message ?? "加载成功",
      duration: const Duration(seconds: 3),
    );
  }
}
