import 'package:go_router/go_router.dart';
import 'package:medidocs/Features/splash/presentation/views/onboarding_view.dart';
import 'package:medidocs/Features/splash/presentation/views/splash_view.dart';


abstract class AppRouter {
  static const kOnboardingView = '/onboardingView';
  static const kLoginView = '/loginView';
  static const kRegisterView = '/registerView';

  static final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) {
          return const SplashView();
        },
      ),
      GoRoute(
        path: kOnboardingView,
        builder: (context, state) => const OnboardingView(),
      ),
      // GoRoute(
      //   path: kLoginView,
      //   builder: (context, state) => const LoginView(),
      // ),
      // GoRoute(
      //   path: kRegisterView,
      //   builder: (context, state) => const RegisterView(),
      // ),
    ],
  );
}
