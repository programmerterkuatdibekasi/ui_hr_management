import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_hr_management/gen/assets.gen.dart';
import 'package:ui_hr_management/providers/auth/sign_in_provider.dart';
import 'package:ui_hr_management/utils/app_style.dart';
import 'package:ui_hr_management/widgets/widgets.dart';

class SignInBottomSheetView extends ConsumerWidget {
  const SignInBottomSheetView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CustomScrollView(
      shrinkWrap: true,
      physics: ScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                SpaceHeight(40.0),
                Center(child: AppText(text: "Sign In", textStyle: AppTextStyle.bold24)),
                SpaceHeight(6.0),
                Center(child: AppText(text: "Sign in to my account", textStyle: AppTextStyle.medium14)),
                SpaceHeight(24.0),
                AppForm(
                  title: "Email",
                  hintText: "My Email",
                  prefixIcon: Assets.icons.icEmail.image(),
                ),
                SpaceHeight(24.0),
                AppForm(
                  title: "Password",
                  hintText: "My Password",
                  prefixIcon: Assets.icons.icPassword.image(),
                  isPassword: true,
                ),
                SpaceHeight(12.0),
                Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Consumer(
                            builder: (_, ref, _) {
                              final isChecked = ref.watch(signInProvider).rememberMe;
                              return Checkbox(
                                value: isChecked,
                                visualDensity: VisualDensity(horizontal: -3, vertical: -4),
                                fillColor: WidgetStatePropertyAll(Color(0xFFF4F3FF)),
                                checkColor: Color(0xFF7A5AF8),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.0)),
                                side: WidgetStateBorderSide.resolveWith(
                                  (states) {
                                    return const BorderSide(
                                      color: Color(0xFF7A5AF8), 
                                      width: 1,
                                      style: BorderStyle.solid
                                    ); // Default
                                  },
                                ),
                                onChanged: (value) => ref.read(signInProvider.notifier).toggleRememberMe(),
                              );
                            }
                          ),
                          AppText(text: "Remember Me", textStyle: AppTextStyle.regular12)
                        ],
                      )
                    ),
                    AppText(text: "Forgot Password?", textStyle: AppTextStyle.regular12.copyWith(color: AppColorStyle.buttonBackgroundPrimary))
                  ],
                ),
                SpaceHeight(24.0),
                AppButton.filled(onPressed: () {}, label: "Sign In", width: double.infinity, borderRadius: 50.0),
                SpaceHeight(32.0),
                Row(
                  spacing: 16.0,
                  children: [
                    Expanded(child: AppDivider(direction: Axis.horizontal, color: AppColorStyle.gray300)),
                    AppText(text: "OR", textStyle: AppTextStyle.medium12.copyWith(color: AppColorStyle.gray400),),
                    Expanded(child: AppDivider(direction: Axis.horizontal, color: AppColorStyle.gray300)),
                  ],
                ),
                SpaceHeight(32.0),
                AppButton.outlined(onPressed: () {}, label: "Sign in With Employee ID", borderRadius: 50.0, width: double.infinity, icon: Assets.icons.icPeople.svg()),
                SpaceHeight(12.0),
                AppButton.outlined(onPressed: () {}, label: "Sign in With Phone", borderRadius: 50.0, width: double.infinity, icon: Assets.icons.icPhone.svg()),
                SpaceHeight(22.0),
                Center(
                  child: RichText(
                    text: TextSpan(
                      text: "Don't have an account? ",
                      style: AppTextStyle.medium12.copyWith(color: AppColorStyle.textPrimary),
                      children: [
                        TextSpan(
                          text: "Sign Up Here",
                          style: AppTextStyle.medium12.copyWith(color: AppColorStyle.purple600),
                        )
                      ]
                    )
                  ),
                )                      
              ],
            ),
          ),
        )
      ],
    );
  }
}