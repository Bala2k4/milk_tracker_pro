import 'package:flutter/material.dart';
import 'package:milk_tracker_pro/core/routers/app_router.dart';
import 'package:milk_tracker_pro/core/themes/app_theme.dart';

class SplashPage extends StatefulWidget {
  final bool isLoggedIn;
  
  const SplashPage({super.key, required this.isLoggedIn});
  
  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _navigateToNextScreen();
  }
  
  void _navigateToNextScreen() async {
    await Future.delayed(const Duration(seconds: 2));
    
    if (mounted) {
      Navigator.pushReplacementNamed(
        context,
        widget.isLoggedIn ? AppRouter.dashboard : AppRouter.login,
      );
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.local_drink_rounded,
              size: 100,
              color: theme.primaryColor,
            ),
            const SizedBox(height: 24),
            Text(
              'Milk Tracker Pro',
              style: theme.headlineLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Tracking your daily milk consumption',
              style: theme.bodyLarge?.copyWith(
                color: theme.hintColor,
              ),
            ),
            const SizedBox(height: 32),
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}