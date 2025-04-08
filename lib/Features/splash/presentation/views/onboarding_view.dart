import 'package:flutter/material.dart';
import 'package:medidocs/Features/splash/presentation/views/widgets/onboarding_view_body.dart';
import 'package:medidocs/core/utils/app_colors.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.white, body: const OnboardingViewBody());
  }
}
