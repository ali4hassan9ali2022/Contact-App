import 'package:contact/Views/home_view.dart';
import 'package:contact/Views/splash_view.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static const String splashView = "/";
  static const String homeView = "/homeView";
  static final router = GoRouter(
    routes: [
      GoRoute(
        path: splashView,
        builder: (context, state) => const SplashView(),
      ),
      GoRoute(path: homeView, builder: (context, state) => const HomeView()),
    ],
  );
}
