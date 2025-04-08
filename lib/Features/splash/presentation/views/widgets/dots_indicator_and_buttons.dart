import 'package:flutter/material.dart';
import 'package:medidocs/Features/splash/presentation/views/widgets/dots_indicator.dart';
import 'package:medidocs/core/utils/app_colors.dart';
import 'package:medidocs/core/widgets/custom_button.dart';

class DotsIndicatorAndButtons extends StatelessWidget {
  const DotsIndicatorAndButtons({
    super.key,
    required this.currentPageIndex,
    required this.text,
    required this.onPressed,
  });

  final int currentPageIndex;
  final String text;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DotsIndicator(currentPageIndex: currentPageIndex),
        const SizedBox(height: 32),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              currentPageIndex != 2
                  ? Expanded(
                      child: CustomButton(
                        foregroundColor: AppColors.kPrimaryColor,
                        text: 'skip',
                        backgroundColor: AppColors.white.withOpacity(0.9),
                        onPressed: () {
                          //GoRouter.of(context).go(AppRouter.kRegisterView);
                        },
                      ),
                    )
                  : const SizedBox(),
              const SizedBox(
                width: 16,
              ),
              Expanded(
                child: CustomButton(
                  foregroundColor: AppColors.white,
                  text: text,
                  backgroundColor: AppColors.kPrimaryColor,
                  onPressed: onPressed,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
