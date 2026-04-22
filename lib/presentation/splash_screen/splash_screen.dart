import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';

/// Splash screen for Spada Learning application
/// Provides branded launch experience while initializing core services
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  bool _isInitializing = true;
  String _initializationStatus = 'Initializing...';

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _initializeApp();
  }

  /// Setup logo animations
  void _setupAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutBack),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );

    _animationController.forward();
  }

  /// Initialize app services and determine navigation path
  Future<void> _initializeApp() async {
    try {
      // Step 1: Check authentication status
      setState(() => _initializationStatus = 'Checking authentication...');
      await Future.delayed(const Duration(milliseconds: 800));
      final isAuthenticated = await _checkAuthenticationStatus();

      // Step 2: Load user preferences
      setState(() => _initializationStatus = 'Loading preferences...');
      await Future.delayed(const Duration(milliseconds: 600));
      await _loadUserPreferences();

      // Step 3: Fetch campus configurations
      setState(() => _initializationStatus = 'Fetching configurations...');
      await Future.delayed(const Duration(milliseconds: 600));
      await _fetchCampusConfigurations();

      // Step 4: Prepare cached lecture data
      setState(() => _initializationStatus = 'Preparing content...');
      await Future.delayed(const Duration(milliseconds: 500));
      await _prepareCachedData();

      // Wait for animation to complete
      await _animationController.forward();
      await Future.delayed(const Duration(milliseconds: 500));

      // Navigate based on authentication status
      if (!mounted) return;
      _navigateToNextScreen(isAuthenticated);
    } catch (e) {
      // Handle initialization errors
      if (!mounted) return;
      _handleInitializationError();
    }
  }

  /// Check if user is authenticated
  Future<bool> _checkAuthenticationStatus() async {
    // Simulate authentication check
    // In production, check secure storage for auth tokens
    await Future.delayed(const Duration(milliseconds: 500));
    return false; // Default to not authenticated for demo
  }

  /// Load user preferences from local storage
  Future<void> _loadUserPreferences() async {
    // Simulate loading preferences
    await Future.delayed(const Duration(milliseconds: 300));
  }

  /// Fetch campus configurations from server
  Future<void> _fetchCampusConfigurations() async {
    // Simulate fetching configurations
    await Future.delayed(const Duration(milliseconds: 400));
  }

  /// Prepare cached lecture data for offline access
  Future<void> _prepareCachedData() async {
    // Simulate preparing cached data
    await Future.delayed(const Duration(milliseconds: 300));
  }

  /// Navigate to appropriate screen based on authentication
  void _navigateToNextScreen(bool isAuthenticated) {
    if (isAuthenticated) {
      // Authenticated users go to dashboard
      Navigator.pushReplacementNamed(context, '/student-dashboard');
    } else {
      // Non-authenticated users go to login
      Navigator.pushReplacementNamed(context, '/login-screen');
    }
  }

  /// Handle initialization errors with retry option
  void _handleInitializationError() {
    setState(() {
      _isInitializing = false;
      _initializationStatus = 'Initialization failed';
    });

    // Show retry option after 5 seconds
    Future.delayed(const Duration(seconds: 5), () {
      if (!mounted) return;
      _showRetryDialog();
    });
  }

  /// Show retry dialog for failed initialization
  void _showRetryDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        final theme = Theme.of(context);
        return AlertDialog(
          title: Text('Connection Error', style: theme.textTheme.titleLarge),
          content: Text(
            'Unable to connect to server. Please check your internet connection and try again.',
            style: theme.textTheme.bodyMedium,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() => _isInitializing = true);
                _initializeApp();
              },
              child: const Text('Retry'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;

    // Set system UI overlay style
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: theme.colorScheme.primary,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      body: Container(
        width: size.width,
        height: size.height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              theme.colorScheme.primary,
              theme.colorScheme.primaryContainer,
              theme.colorScheme.secondary,
            ],
            stops: const [0.0, 0.5, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              // Animated logo section
              _buildAnimatedLogo(theme),
              SizedBox(height: size.height * 0.04),
              // App name
              _buildAppName(theme),
              const Spacer(flex: 2),
              // Loading indicator and status
              _buildLoadingSection(theme),
              SizedBox(height: size.height * 0.08),
            ],
          ),
        ),
      ),
    );
  }

  /// Build animated logo with scale and fade effects
  Widget _buildAnimatedLogo(ThemeData theme) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Opacity(
            opacity: _fadeAnimation.value,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomIconWidget(
                      iconName: 'school',
                      size: 56,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'SL',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  /// Build app name text
  Widget _buildAppName(ThemeData theme) {
    return AnimatedBuilder(
      animation: _fadeAnimation,
      builder: (context, child) {
        return Opacity(
          opacity: _fadeAnimation.value,
          child: Column(
            children: [
              Text(
                'Spada Learning',
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Your Gateway to Knowledge',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.white.withValues(alpha: 0.9),
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// Build loading indicator and status section
  Widget _buildLoadingSection(ThemeData theme) {
    return AnimatedBuilder(
      animation: _fadeAnimation,
      builder: (context, child) {
        return Opacity(
          opacity: _fadeAnimation.value,
          child: Column(
            children: [
              _isInitializing
                  ? SizedBox(
                      width: 32,
                      height: 32,
                      child: CircularProgressIndicator(
                        strokeWidth: 3,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Colors.white.withValues(alpha: 0.9),
                        ),
                      ),
                    )
                  : CustomIconWidget(
                      iconName: 'error_outline',
                      size: 32,
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
              const SizedBox(height: 16),
              Text(
                _initializationStatus,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.white.withValues(alpha: 0.8),
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
