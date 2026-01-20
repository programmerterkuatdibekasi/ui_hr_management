import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:ui_hr_management/utils/constant.dart';
import '../../hive_registrar.g.dart';

class HiveManager {
  HiveManager._();

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapters();
    await Hive.openBox<bool>(Constant.onBoardingTableKey);
  }
}