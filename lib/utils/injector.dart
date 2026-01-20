import 'package:get_it/get_it.dart';
import 'package:ui_hr_management/services/on_boarding_local_service.dart';

class Injector {
  Injector._();
  
  static final GetIt locator = GetIt.instance;
  
  static void setUp() {
    locator.registerLazySingleton<OnBoardingLocalService>(() => OnBoardingLocalService());
  }
}