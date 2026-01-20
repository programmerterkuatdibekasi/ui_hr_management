import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_hr_management/utils/app_style.dart';
import 'package:ui_hr_management/utils/hive/hive_manager.dart';

import 'utils/injector.dart';
import 'utils/router/router.dart';

Future<void> main() async {
  await HiveManager.init();
  Injector.setUp();
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter Demo',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        progressIndicatorTheme: ProgressIndicatorThemeData(
          color: AppColorStyle.primary,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
        )
      ),
      routerConfig: router,
    );
  }
}
