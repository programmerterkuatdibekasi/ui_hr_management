import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'on_boarding_provider.g.dart';

@Riverpod()
class OnBoarding extends _$OnBoarding {
  @override
  int build() => 0;

  void setIndex(int index) {
    state = index;
  }
}