import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_hr_management/services/on_boarding_local_service.dart';
import 'package:ui_hr_management/utils/injector.dart';
import 'package:ui_hr_management/utils/router/router.dart';
import 'package:ui_hr_management/widgets/spaces.dart';

import '../gen/assets.gen.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(seconds: 2), () {
        final showOnBoarding = Injector.locator<OnBoardingLocalService>().getShowOnBoarding();
        if(mounted) {

          if (showOnBoarding) {
            context.goNamed(AppRouteName.onBoarding);
            return;
          }
          context.goNamed(AppRouteName.home);
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Spacer(),
            Assets.images.logo.image(),
            Spacer(),
            CircularProgressIndicator(),
            SpaceHeight(10.0),
          ],
        ),
      ),
    );
  }
}