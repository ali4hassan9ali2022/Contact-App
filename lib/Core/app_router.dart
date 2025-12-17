

import 'package:contact/Views/splash_view.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static const String splashView = "/";
  static final router = GoRouter(routes: [
    GoRoute(
      path: splashView,
      builder: (context, state) => const SplashView(),
    )
  ]);
}