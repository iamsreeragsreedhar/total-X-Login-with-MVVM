import 'package:flutter_application_1/feature/login/view/home_page.dart';
import 'package:flutter_application_1/feature/login/view/login.dart';
import 'package:go_router/go_router.dart';

class AppRoutes {
  static const String login = '/';
  static const String home = '/home';
}

final routes = GoRouter(
  initialLocation: AppRoutes.login,
  routes: [
    GoRoute(path: AppRoutes.login, builder: (context, state) => const Login()),
    GoRoute(path: AppRoutes.home, builder: (context, state) => const HomePage()),
  ],
);
