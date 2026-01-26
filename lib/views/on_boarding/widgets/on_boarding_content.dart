import 'package:flutter/material.dart';
import 'package:ui_hr_management/models/on_boarding_model.dart';
import '../../../gen/assets.gen.dart';
import '../../../utils/app_style.dart';
import '../../../widgets/widgets.dart';

class OnBoardingContent extends StatelessWidget {
  final OnBoardingModel onBoarding;
  final int index;
  final VoidCallback onNext, onSkip, onSignIn, onSignUp;
  final bool isLastIndex, isActive;
  const OnBoardingContent({
    super.key, 
    required this.onBoarding, 
    required this.index, 
    required this.isLastIndex, 
    required this.isActive,
    required this.onNext,
    required this.onSkip,
    required this.onSignIn,
    required this.onSignUp,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height / 1.5;
    return Column(
      children: [
        Container(
          height: height,
          width: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(Assets.images.onBoardingBackground.path),
              fit: BoxFit.cover
            )
          ),
          child: Image.asset(onBoarding.image),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.0),
          child: Column(
            children: [
              AppText(text: onBoarding.title, textStyle: AppTextStyle.bold24, align: TextAlign.center),
              SpaceHeight(12.0),
              AppText(text: onBoarding.description, textStyle: AppTextStyle.medium13, align: TextAlign.center),
            ],
          ),
        ),
        if(!isLastIndex)...[
          SpaceHeight(24.0),
          Row(
            mainAxisAlignment: .center,
            spacing: 2.0,
            children: List.generate(3, (index) => AppCard(
                width: 20.0,
                height: 6.0,
                backgroundColor: index == this.index ? AppColorStyle.buttonBackgroundPrimary : AppColorStyle.purple100,
                elevation: 0.0,
                child: SizedBox.shrink()
              ),
            ),
          ),
        ],
        Spacer(),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.0),
          child: Column(
            spacing: 16.0,
            children: [
              AppButton.filled(
                width: double.infinity,
                borderRadius: 50.0,
                height: 48.0,
                onPressed: isLastIndex ? onSignIn : onNext,
                label: isLastIndex ? "Sign In" : "Next",
              ),
              AppButton.outlined(
                width: double.infinity,
                borderRadius: 50.0,
                height: 48.0,
                onPressed: isLastIndex ? onSignUp : onSkip,
                label: isLastIndex ? "Sign Up" :"Skip",
              ),
            ],
          ),
        ),
      ],
    );
  }
}