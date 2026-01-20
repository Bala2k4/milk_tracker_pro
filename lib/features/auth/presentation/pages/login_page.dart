import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:formz/formz.dart';
import 'package:milk_tracker_pro/core/constants/app_constants.dart';
import 'package:milk_tracker_pro/core/routers/app_router.dart';
import 'package:milk_tracker_pro/core/themes/app_theme.dart';
import 'package:milk_tracker_pro/features/auth/presentation/providers/auth_provider.dart';
import 'package:milk_tracker_pro/features/auth/presentation/widgets/auth_text_field.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});
  
  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoginMode = true;
  bool _obscurePassword = true;
  
  @override
  void initState() {
    super.initState();
    _emailController.addListener(_onEmailChanged);
    _passwordController.addListener(_onPasswordChanged);
  }
  
  void _onEmailChanged() {
    ref.read(authProvider.notifier).emailChanged(_emailController.text);
  }
  
  void _onPasswordChanged() {
    ref.read(authProvider.notifier).passwordChanged(_passwordController.text);
  }
  
  void _toggleLoginMode() {
    setState(() {
      _isLoginMode = !_isLoginMode;
      _emailController.clear();
      _passwordController.clear();
    });
  }
  
  void _togglePasswordVisibility() {
    setState(() {
      _obscurePassword = !_obscurePassword;
    });
  }
  
  Future<void> _submit() async {
    if (!ref.read(authProvider).isValid) return;
    
    if (_isLoginMode) {
      await ref.read(authProvider.notifier).signInWithEmailAndPassword();
    } else {
      await ref.read(authProvider.notifier).signUpWithEmailAndPassword();
    }
    
    final state = ref.read(authProvider);
    if (state.status == FormzSubmissionStatus.success) {
      if (mounted) {
        Navigator.pushReplacementNamed(context, AppRouter.dashboard);
      }
    } else if (state.status == FormzSubmissionStatus.failure) {
      _showErrorDialog(state.errorMessage ?? 'Authentication failed');
    }
  }
  
  Future<void> _signInWithGoogle() async {
    await ref.read(authProvider.notifier).signInWithGoogle();
    
    final state = ref.read(authProvider);
    if (state.status == FormzSubmissionStatus.success && mounted) {
      Navigator.pushReplacementNamed(context, AppRouter.dashboard);
    } else if (state.status == FormzSubmissionStatus.failure) {
      _showErrorDialog(state.errorMessage ?? 'Google sign in failed');
    }
  }
  
  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
  
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final state = ref.watch(authProvider);
    
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),
              // App Logo/Title
              Column(
                children: [
                  Icon(
                    Icons.local_drink_rounded,
                    size: 80,
                    color: theme.primaryColor,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    AppConstants.appName,
                    style: theme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Track your daily milk consumption',
                    style: theme.bodyMedium?.copyWith(
                      color: theme.hintColor,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 40),
              
              // Email Field
              AuthTextField(
                controller: _emailController,
                labelText: 'Email',
                hintText: 'Enter your email',
                prefixIcon: Icons.email_rounded,
                keyboardType: TextInputType.emailAddress,
                errorText: state.email.error == EmailValidationError.invalid
                    ? 'Please enter a valid email'
                    : null,
              ),
              
              const SizedBox(height: 16),
              
              // Password Field
              AuthTextField(
                controller: _passwordController,
                labelText: 'Password',
                hintText: 'Enter your password',
                prefixIcon: Icons.lock_rounded,
                obscureText: _obscurePassword,
                suffixIcon: IconButton(
                  onPressed: _togglePasswordVisibility,
                  icon: Icon(
                    _obscurePassword 
                        ? Icons.visibility_off_rounded 
                        : Icons.visibility_rounded,
                    color: theme.hintColor,
                  ),
                ),
                errorText: state.password.error == PasswordValidationError.invalid
                    ? 'Password must be at least 6 characters'
                    : null,
              ),
              
              const SizedBox(height: 24),
              
              // Submit Button
              ElevatedButton(
                onPressed: state.isValid && state.status != FormzSubmissionStatus.inProgress
                    ? _submit
                    : null,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: state.status == FormzSubmissionStatus.inProgress
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(
                        _isLoginMode ? 'Sign In' : 'Sign Up',
                        style: theme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
              ),
              
              const SizedBox(height: 16),
              
              // Google Sign In Button
              OutlinedButton(
                onPressed: state.status != FormzSubmissionStatus.inProgress
                    ? _signInWithGoogle
                    : null,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: BorderSide(color: theme.outlineColor),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/google_logo.png',
                      height: 24,
                      width: 24,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Continue with Google',
                      style: theme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Toggle Mode
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _isLoginMode 
                        ? "Don't have an account?" 
                        : "Already have an account?",
                    style: theme.bodyMedium,
                  ),
                  TextButton(
                    onPressed: state.status != FormzSubmissionStatus.inProgress
                        ? _toggleLoginMode
                        : null,
                    child: Text(
                      _isLoginMode ? 'Sign Up' : 'Sign In',
                      style: theme.bodyMedium?.copyWith(
                        color: theme.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}