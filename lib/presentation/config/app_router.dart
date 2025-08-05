import 'package:flutter/material.dart';
import 'package:tinder_demo/features/dashboard/presentation/pages/dashboard_screen.dart';
import 'package:tinder_demo/presentation/config/app_route_path.dart';
import 'package:go_router/go_router.dart';
import 'package:tinder_demo/splash_screen.dart';

class AppRouter{

static final GoRouter _router = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        name: '/',
          path: AppRoutePath.root,
          builder: (BuildContext context, GoRouterState state) {
          return const SplashScreen();
        },
      ),

      GoRoute(
        path: AppRoutePath.dashboard,
        builder: (BuildContext context, GoRouterState state) {
          return const DashboardScreen();
        },
      ),

    ]
);



static GoRouter get router => _router;
}