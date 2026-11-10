import 'package:flutter/material.dart';
import 'package:flutter_auth/core/config/app_routes.dart';
import 'package:flutter_auth/feature/home/view/home_view.dart';
import 'package:flutter_auth/feature/login/view/login_page.dart';
import 'package:flutter_auth/feature/splash/view/splash_page.dart';
import 'package:go_router/go_router.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  observers: [],
  navigatorKey: rootNavigatorKey,
  initialLocation: '/${AppRoutes.splash}',
  debugLogDiagnostics: true,
  routes: [
    GoRoute(
      path: '/${AppRoutes.home}',
      name: AppRoutes.home,
      builder: (_, state) => const HomeView(),
    ),
    GoRoute(
      path: '/${AppRoutes.splash}',
      name: AppRoutes.splash,
      builder: (_, state) => const SplashPage(),
    ),
    GoRoute(
      path: '/${AppRoutes.login}',
      name: AppRoutes.login,
      builder: (_, state) => const LoginPage(),
    ),
  ],
);
