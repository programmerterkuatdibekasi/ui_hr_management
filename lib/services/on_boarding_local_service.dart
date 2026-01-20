import 'package:hive_ce_flutter/hive_flutter.dart';

import '../utils/constant.dart';

class OnBoardingLocalService {
  final Box<bool> _onBoardingBox = Hive.box<bool>(Constant.onBoardingTableKey);

  bool getShowOnBoarding() => _onBoardingBox.get(Constant.onBoardingTableKey) ?? true;

  Future<void> setShowOnBoarding({required bool show}) async {
    await _onBoardingBox.put(Constant.onBoardingTableKey, show);
  }
}