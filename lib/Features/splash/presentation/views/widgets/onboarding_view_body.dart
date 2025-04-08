import 'package:flutter/material.dart';
import 'package:medidocs/Features/splash/presentation/views/widgets/custom_page_view.dart';
import 'package:medidocs/Features/splash/presentation/views/widgets/dots_indicator_and_buttons.dart';
import 'package:medidocs/core/utils/size_config.dart';

class OnboardingViewBody extends StatefulWidget {
  const OnboardingViewBody({super.key});

  @override
  State<OnboardingViewBody> createState() => _OnboardingViewBodyState();
}

class _OnboardingViewBodyState extends State<OnboardingViewBody> {
  late PageController pageController;
  int currentPageIndex = 0;
  String text = 'Continue';

  @override
  void initState() {
    pageController = PageController();
    pageController.addListener(() {
      currentPageIndex = pageController.page!.round();
      currentPageIndex == 2 ? text = 'letsGetStarted' : text = 'Continue';
      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: CustomPageView(pageController: pageController),
          ),
          Positioned(
            bottom: -10,
            left: 0,
            right: 0,
            child: DotsIndicatorAndButtons(
              currentPageIndex: currentPageIndex,
              text: text,
              onPressed:
                  currentPageIndex != 2
                      ? () {
                        pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      }
                      : () {
                        //GoRouter.of(context).go(AppRouter.kRegisterView);
                      },
            ),
          ),
        ],
      ),
    );
  }
}
