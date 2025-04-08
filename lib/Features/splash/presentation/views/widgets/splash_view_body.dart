import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medidocs/Features/splash/presentation/views/widgets/custom_circular_indicator.dart';
import 'package:medidocs/Features/splash/presentation/views/widgets/logo_and_sliding_text.dart';
import 'package:medidocs/core/utils/app_router.dart';
import 'package:medidocs/core/utils/size_config.dart';

class SplashViewbody extends StatefulWidget {
  const SplashViewbody({super.key});

  @override
  State<SplashViewbody> createState() => _SplashViewbodyState();
}

class _SplashViewbodyState extends State<SplashViewbody>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<Offset> slidingAnimation;
  //final AppPreferences _appPreferences = getIt.get<AppPreferences>();

  late Timer _timer;

  @override
  void initState() {
    super.initState();
    initSlidingAnimation();
    _timer = Timer(const Duration(seconds: 2), () {
      if (mounted) {
        GoRouter.of(context).go(AppRouter.kOnboardingView);
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: SizedBox(height: SizeConfig.height * .3)),
        SliverToBoxAdapter(
          child: LogoAndSlidingText(slidingAnimation: slidingAnimation),
        ),
        const SliverFillRemaining(
          child: Align(
            alignment: Alignment.bottomCenter,
            child: CustomCircularIndicator(),
          ),
        ),
      ],
    );
  }

  void initSlidingAnimation() {
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    slidingAnimation = Tween<Offset>(
      begin: const Offset(0, 2),
      end: Offset.zero,
    ).animate(animationController);

    animationController.forward();
  }

  // _goNext() async {
  //   _appPreferences.isUserLoggedIn().then((isUserLoggedIn) => {
  //         if (isUserLoggedIn)
  //           {
  //             // navigate to main screen
  //             _appPreferences.getToken().then((value) {
  //               if (JwtDecoder.decode(value)['role'] == 'StoreManager') {
  //                 GoRouter.of(context).go(AppRouter.kStoreManagerView);
  //               } else if (JwtDecoder.decode(value)['role'] == 'Cashier') {
  //                 GoRouter.of(context).go(AppRouter.kAddCashierView);
  //               } else {
  //                 GoRouter.of(context).go(AppRouter.kHomeLayoutView);
  //               }
  //             }),
  //           }
  //         else
  //           {
  //             _appPreferences
  //                 .isOnBoardingScreenViewed()
  //                 .then((isOnBoardingScreenViewed) => {
  //                       if (isOnBoardingScreenViewed)
  //                         {
  //                           // navigate to login screen

  //                           GoRouter.of(context).go(AppRouter.kLoginView),
  //                         }
  //                       else
  //                         {
  //                           // navigate to onboarding screen

  //                           GoRouter.of(context).go(AppRouter.kOnboardingView),
  //                         }
  //                     })
  //           }
  //       });
  // }

  void navigateToHome() {
    Future.delayed(const Duration(seconds: 2), () {
      GoRouter.of(context).go(AppRouter.kOnboardingView);
    });
  }
}
