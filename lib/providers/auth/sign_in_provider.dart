import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sign_in_state.dart';
part 'sign_in_provider.freezed.dart';
part 'sign_in_provider.g.dart';

@Riverpod()
class SignIn extends _$SignIn {
  @override
  SignInState build() {
    return SignInState.initial();
  }

  void toggleRememberMe() {
    state = state.copyWith(rememberMe: !state.rememberMe);
  }
}