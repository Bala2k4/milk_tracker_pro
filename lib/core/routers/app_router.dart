class AppRouter {
  static const String splash = '/';
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String monthDetail = '/month/:monthId';
  static const String calculator = '/calculator';
  static const String settings = '/settings';
}

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRouter.splash:
        return MaterialPageRoute(builder: (_) => const SplashPage());
      case AppRouter.login:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case AppRouter.dashboard:
        return MaterialPageRoute(builder: (_) => const DashboardPage());
      // TODO: Add other routes as we build them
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