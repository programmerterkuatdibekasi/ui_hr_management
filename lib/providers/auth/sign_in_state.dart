part of "sign_in_provider.dart";

@freezed
abstract class SignInState with _$SignInState {
  factory SignInState({
    @Default(false) bool rememberMe,
  }) = _SignInState;

  factory SignInState.initial() => SignInState(
    rememberMe: false,
  );
}