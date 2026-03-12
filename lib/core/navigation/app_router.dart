import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/gallery/presentation/pages/gallery_page.dart';
import '../../features/trash/presentation/pages/trash_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';

class AppRouter {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String home = '/';
  static const String trash = '/trash';

  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(
        path: splash,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: onboarding,
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: home,
        builder: (context, state) => const GalleryPage(),
      ),
      GoRoute(
        path: trash,
        builder: (context, state) => const TrashPage(),
      ),
    ],
  );
}
