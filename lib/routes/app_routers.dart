import 'package:flutter/material.dart';
import 'package:food_app/features/auth/views/log_in_view.dart';
import 'package:food_app/features/auth/views/main_screen.dart';
import 'package:food_app/features/auth/views/set_fingerprint_screen.dart';
import 'package:food_app/features/home/view/home_screen.dart';
import 'package:food_app/features/splash/views/favourite_item.dart';
import 'package:food_app/features/splash/views/onboarding_screen.dart';
import 'package:food_app/features/splash/views/splash_screen.dart';
import 'package:food_app/routes/router_name.dart';
import 'package:go_router/go_router.dart';

class AppRouters {
  static final GoRouter router = GoRouter(
    initialLocation: RouterName.splash,
    routes: [
      GoRoute(
        path: RouterName.splash,
        name: 'splash',
        builder: (BuildContext context, GoRouterState state) {
          return const SplashScreen();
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
          return const HomeScreen();
        },
      ),
    ],
  );
}