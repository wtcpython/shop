import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:flutter/cupertino.dart' show CupertinoThemeData;
import 'package:flutter/material.dart' show ThemeData;
import 'package:flutter/widgets.dart';
import 'package:shop/pages/Login/index.dart';
import 'package:shop/pages/Main/index.dart';

Widget getRootWidget() {
  return AdaptiveApp(
    materialDarkTheme: ThemeData.dark(),
    cupertinoDarkTheme: const CupertinoThemeData(brightness: Brightness.dark),
    routes: getRootRoutes(),
  );
}

Map<String, Widget Function(BuildContext)> getRootRoutes() {
  return {"/": (context) => MainPage(), "/login": (context) => LoginPage()};
}
