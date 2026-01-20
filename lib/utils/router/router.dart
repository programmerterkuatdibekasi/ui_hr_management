import 'package:go_router/go_router.dart';
import 'package:ui_hr_management/views/home/home_view.dart';
import 'package:ui_hr_management/views/on_boarding/on_boarding_view.dart';
import 'package:ui_hr_management/views/splash_view.dart';

final router = GoRouter(
  initialLocation: AppRoutePath.splashView,
  routes: [
    GoRoute(
      name: AppRouteName.splashView,
      path: AppRoutePath.splashView,
      builder: (context, state) => const SplashView(),
    ),
    GoRoute(
      name: AppRouteName.onBoarding,
      path: AppRoutePath.onBoarding,
      builder: (context, state) => const OnBoardingView(),
    ),
    GoRoute(
      name: AppRouteName.home,
      path: AppRoutePath.home,
      builder: (context, state) => const HomeView(),
    ),
  ],
);

abstract class AppRouteName {
  static const String splashView = "splash_view";
  static const String onBoarding = "on_boarding";
  static const String home = "home";
}

abstract class AppRoutePath {
  static const String splashView = "/";
  static const String onBoarding = "/on_boarding";
  static const String home = "/home";
}