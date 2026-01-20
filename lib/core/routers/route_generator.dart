import 'package:flutter/material.dart';
import 'package:milk_tracker_pro/core/routers/app_router.dart';
import 'package:milk_tracker_pro/features/auth/presentation/pages/login_page.dart';
import 'package:milk_tracker_pro/features/auth/presentation/pages/splash_page.dart';
import 'package:milk_tracker_pro/features/calculator/presentation/pages/calculator_page.dart';
import 'package:milk_tracker_pro/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:milk_tracker_pro/features/milk_tracker/presentation/pages/month_detail_page.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRouter.splash:
        final isLoggedIn = settings.arguments as bool? ?? false;
        return MaterialPageRoute(
          builder: (_) => SplashPage(isLoggedIn: isLoggedIn),
        );
      case AppRouter.login:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case AppRouter.dashboard:
        return MaterialPageRoute(builder: (_) => const DashboardPage());
      case AppRouter.monthDetail:
        final monthId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => MonthDetailPage(monthId: monthId),
        );
      case AppRouter.calculator:
        return MaterialPageRoute(builder: (_) => const CalculatorPage());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}