import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:milk_tracker_pro/core/firebase/firebase_config.dart';
import 'package:milk_tracker_pro/core/providers/app_provider.dart';
import 'package:milk_tracker_pro/core/routers/route_generator.dart';
import 'package:milk_tracker_pro/core/themes/app_theme.dart';
import 'package:milk_tracker_pro/features/auth/presentation/providers/auth_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseConfig.initialize();
  
  runApp(
    ProviderScope(
      overrides: [
        authProvider.overrideWith((ref) {
          return AuthNotifier(ref.watch(authRepositoryProvider));
        }),
      ],
      child: const MilkTrackerApp(),
    ),
  );
}

class MilkTrackerApp extends ConsumerWidget {
  const MilkTrackerApp({super.key});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);
    
    return MaterialApp(
      title: 'Milk Tracker Pro',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: authState.when(
        data: (user) => user != null 
            ? const DashboardPage()
            : const LoginPage(),
        loading: () => const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
        error: (error, stack) => const LoginPage(),
      ),
      onGenerateRoute: RouteGenerator.generateRoute,
    );
  }
}


