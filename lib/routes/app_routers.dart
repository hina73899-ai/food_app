import 'package:material_ui/material_ui.dart';
import 'package:food_app/features/auth/views/log_in_view.dart';
import 'package:food_app/features/auth/views/forgot_password_view.dart';
import 'package:food_app/features/auth/views/sign_up_view.dart';
import 'package:food_app/features/auth/views/main_screen.dart';
import 'package:food_app/features/auth/views/set_fingerprint_screen.dart';
import 'package:food_app/features/home/view/app_shell.dart';
import 'package:food_app/features/splash/views/favourite_item.dart';
import 'package:food_app/features/splash/views/onboarding_screen.dart';
import 'package:food_app/features/splash/views/splash_screen.dart';
import 'package:food_app/routes/router_name.dart';
import 'package:go_router/go_router.dart';

class AppRouters {
  static GoRouter createRouter({required bool isFirstTime}) {
    return GoRouter(
      initialLocation: RouterName.splash,
      routes: [
        GoRoute(
          path: RouterName.splash,
          name: 'splash',
          builder: (BuildContext context, GoRouterState state) {
            return SplashScreen(isFirstTime: isFirstTime);
          },
        ),
        GoRoute(
          path: RouterName.onboarding,
          name: 'onboarding',
          builder: (BuildContext context, GoRouterState state) {
            return const OnboardingScreen();
          },
        ),
        GoRoute(
          path: RouterName.mainScreen,
          name: 'main-screen',
          builder: (BuildContext context, GoRouterState state) {
            return const MainScreen();
          },
        ),
        GoRoute(
          path: RouterName.favouriteItem,
          name: 'favourite-item',
          builder: (BuildContext context, GoRouterState state) {
            return const FavouriteItem();
          },
        ),
        GoRoute(
          path: RouterName.loginView,
          name: 'login-view',
          builder: (BuildContext context, GoRouterState state) {
            return const LogInView();
          },
        ),
        GoRoute(
          path: RouterName.signup,
          name: 'signup',
          builder: (BuildContext context, GoRouterState state) {
            return const SignUpView();
          },
        ),
        GoRoute(
          path: RouterName.forgotPassword,
          name: 'forgot-password',
          builder: (BuildContext context, GoRouterState state) {
            return const ForgotPasswordView();
          },
        ),
        GoRoute(
          path: RouterName.fingerprintView,
          name: 'fingerprint-view',
          builder: (BuildContext context, GoRouterState state) {
            return const SetFingerprintScreen();
          },
        ),
        GoRoute(
          path: RouterName.homeScreen,
          name: 'homescreen',
          builder: (BuildContext context, GoRouterState state) {
            return const AppShell();
          },
        ),
      ],
    );
  }
}
