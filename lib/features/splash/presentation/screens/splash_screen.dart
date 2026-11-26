import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import '../../../core/services/location_service.dart';
import '../../../core/services/map_style_service.dart';
import '../../../core/services/lane_service.dart';
import '../../../core/app_config.dart';
import '../../onboarding/presentation/screens/onboarding_screen.dart';
import '../../map/presentation/screens/map_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  bool _servicesInitialized = false;
  String _statusText = 'Initializing...';
  double _progress = 0.0;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _initializeServices();
  }

  void _setupAnimations() {
    _animationController = AnimationController(
      duration: Duration(milliseconds: AppConfig.aiLoaderDuration),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );

    _animationController.repeat(reverse: true);
  }

  Future<void> _initializeServices() async {
    final steps = [
      ('Loading map styles...', 0.2, () => context.read<MapStyleService>().initialize()),
      ('Loading lane data...', 0.5, () => context.read<LaneService>().initialize()),
      ('Initializing location...', 0.8, () => context.read<LocationService>().initialize()),
    ];

    for (final (status, progress, action) in steps) {
      setState(() {
        _statusText = status;
        _progress = progress;
      });
      await action();
      await Future.delayed(const Duration(milliseconds: 300));
    }

    setState(() {
      _statusText = 'Ready!';
      _progress = 1.0;
      _servicesInitialized = true;
    });

    await Future.delayed(const Duration(milliseconds: 500));

    if (mounted) {
      _navigateToNextScreen();
    }
  }

  void _navigateToNextScreen() {
    // Check if onboarding is needed (first launch)
    // For now, go directly to map
    Navigator.of(context).pushReplacementNamed('/map');
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF143D48) : const Color(0xFFF7F5F5),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // AI Loader Animation
            AnimatedBuilder(
              animation: _animationController,
              builder: (context, child) {
                return FadeTransition(
                  opacity: _fadeAnimation,
                  child: ScaleTransition(
                    scale: _scaleAnimation,
                    child: SizedBox(
                      width: 200,
                      height: 200,
                      child: Lottie.asset(
                        'assets/anim/ai-loader.json',
                        fit: BoxFit.contain,
                        repeat: true,
                        frameRate: FrameRate(AppConfig.aiLoaderFrameRate),
                      ),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 32),

            // App Name
            Text(
              AppConfig.appName,
              style: theme.textTheme.displaySmall?.copyWith(
                fontWeight: FontWeight.w700,
                letterSpacing: -0.5,
              ),
            ),

            const SizedBox(height: 8),

            // Version
            Text(
              'Version ${AppConfig.version} (${AppConfig.versionCode})',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.5),
              ),
            ),

            const SizedBox(height: 48),

            // Progress indicator
            SizedBox(
              width: 200,
              child: Column(
                children: [
                  LinearProgressIndicator(
                    value: _progress,
                    backgroundColor: theme.colorScheme.outline.withOpacity(0.2),
                    valueColor: AlwaysStoppedAnimation<Color>(theme.colorScheme.primary),
                    minHeight: 4,
                    borderRadius: BorderRadius.circular(2),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _statusText,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}