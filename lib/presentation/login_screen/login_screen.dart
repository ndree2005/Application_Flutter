import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import './widgets/campus_selector_widget.dart';
import './widgets/login_form_widget.dart';
import './widgets/signup_link_widget.dart';
import './widgets/social_login_widget.dart';

/// Login screen for Spada Learning application
/// Provides secure authentication for students, educators, and administrators
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();

  String? _selectedCampus;
  bool _isLoading = false;

  // Mock credentials for testing
  final Map<String, Map<String, String>> _mockCredentials = {
    'student@spada.edu': {
      'password': 'student123',
      'role': 'student',
      'name': 'John Doe',
    },
    'educator@spada.edu': {
      'password': 'educator123',
      'role': 'educator',
      'name': 'Dr. Jane Smith',
    },
    'admin@spada.edu': {
      'password': 'admin123',
      'role': 'admin',
      'name': 'Admin User',
    },
  };

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    // Unfocus to dismiss keyboard
    FocusScope.of(context).unfocus();

    setState(() => _isLoading = true);

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    final email = _emailController.text.trim().toLowerCase();
    final password = _passwordController.text;

    if (_mockCredentials.containsKey(email)) {
      final credentials = _mockCredentials[email]!;
      if (credentials['password'] == password) {
        // Success - trigger haptic feedback
        HapticFeedback.mediumImpact();

        if (!mounted) return;

        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Welcome back, ${credentials['name']}!'),
            backgroundColor: Theme.of(context).colorScheme.tertiary,
            duration: const Duration(seconds: 2),
          ),
        );

        // Navigate based on role
        await Future.delayed(const Duration(milliseconds: 500));
        if (!mounted) return;

        final role = credentials['role'];
        if (role == 'student') {
          Navigator.pushReplacementNamed(context, '/student-dashboard');
        } else if (role == 'educator') {
          Navigator.pushReplacementNamed(context, '/student-dashboard');
        } else {
          Navigator.pushReplacementNamed(context, '/student-dashboard');
        }
        return;
      }
    }

    // Failed login
    setState(() => _isLoading = false);

    if (!mounted) return;

    // Show error message
    String errorMessage = 'Invalid email or password';
    if (_selectedCampus == null) {
      errorMessage = 'Please select your campus';
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(errorMessage),
        backgroundColor: Theme.of(context).colorScheme.error,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  Future<void> _handleGoogleLogin() async {
    setState(() => _isLoading = true);

    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

    setState(() => _isLoading = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Google login feature coming soon'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  Future<void> _handleMicrosoftLogin() async {
    setState(() => _isLoading = true);

    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

    setState(() => _isLoading = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Microsoft login feature coming soon'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight:
                    MediaQuery.of(context).size.height -
                    MediaQuery.of(context).padding.top -
                    MediaQuery.of(context).padding.bottom,
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 6.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 4.h),

                    // Logo section
                    Center(
                      child: Column(
                        children: [
                          Container(
                            width: 20.w,
                            height: 20.w,
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary,
                              borderRadius: BorderRadius.circular(4.w),
                            ),
                            child: Center(
                              child: Text(
                                'S',
                                style: theme.textTheme.displayMedium?.copyWith(
                                  color: theme.colorScheme.onPrimary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            'Spada Learning',
                            style: theme.textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 1.h),
                          Text(
                            'Welcome back! Please login to continue123',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 4.h),

                    // Campus selector
                    CampusSelectorWidget(
                      selectedCampus: _selectedCampus,
                      onCampusChanged: (value) {
                        setState(() => _selectedCampus = value);
                      },
                      isEnabled: !_isLoading,
                    ),
                    SizedBox(height: 3.h),

                    // Login form
                    LoginFormWidget(
                      emailController: _emailController,
                      passwordController: _passwordController,
                      isLoading: _isLoading,
                      onLogin: _handleLogin,
                    ),
                    SizedBox(height: 3.h),

                    // Social login options
                    SocialLoginWidget(
                      isLoading: _isLoading,
                      onGoogleLogin: _handleGoogleLogin,
                      onMicrosoftLogin: _handleMicrosoftLogin,
                    ),
                    SizedBox(height: 3.h),

                    // Sign up link
                    SignupLinkWidget(isEnabled: !_isLoading),
                    SizedBox(height: 4.h),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
