import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_hr_management/models/on_boarding_model.dart';
import 'package:ui_hr_management/providers/on_boarding_provider.dart';
import 'package:ui_hr_management/utils/dialog_helper.dart';
import 'package:ui_hr_management/views/auth/sign_in_bottom_sheet_view.dart';
import 'package:ui_hr_management/views/on_boarding/widgets/on_boarding_content.dart';
import '../../gen/assets.gen.dart';
class OnBoardingView extends ConsumerStatefulWidget {
  const OnBoardingView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends ConsumerState<OnBoardingView> {
  late PageController _pageController;

  final listOnBoarding = [
    OnBoardingModel(
      title: "Welcome to Workmate!", 
      description: "Make Smart Decisions! Set clear timelines for projects and celebrate your achievements!", 
      image: Assets.images.onBoarding1.path,
    ),
    OnBoardingModel(
      title: "Manage Stress Effectively",
      description: "Stay Balanced! Track your workload and maintain a healthy stress level with ease.",
      image: Assets.images.onBoarding2.path,
    ),
    OnBoardingModel(
      title: "Plan for Success",
      description: "Your Journey Starts Here! Earn achievement badges as you conquer your tasks. Let's get started!",
      image: Assets.images.onBoarding3.path,
    ),
    OnBoardingModel(
      title: "Navigate Your Work Journey Efficient & Easy",
      description: "Increase your work management & career development radically",
      image: Assets.images.onBoarding4.path,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: PageView.builder(
          controller: _pageController,
          itemCount: listOnBoarding.length,
          physics: ClampingScrollPhysics(),
          onPageChanged: (index) => ref.read(onBoardingProvider.notifier).setIndex(index),
          itemBuilder: (context, index) {
            final OnBoardingModel onBoarding = listOnBoarding[index];
            final bool isActive = index == ref.watch(onBoardingProvider);
            final bool isLastIndex = index == listOnBoarding.length - 1;
            return OnBoardingContent(
              onBoarding: onBoarding,
              index: index,
              isActive: isActive,
              isLastIndex: isLastIndex,
              onNext: () => _pageController.nextPage(
                duration: Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              ),
              onSkip: () => _pageController.animateToPage(
                listOnBoarding.length - 1,
                duration: Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              ),
              onSignIn: () {
                DialogHelper.showBottomSheet(
                  context: context, 
                  child: SignInBottomSheetView()
                );
              },
              onSignUp: () {
                
              },
            );
          },
        ),
      ),
    );
  }
}