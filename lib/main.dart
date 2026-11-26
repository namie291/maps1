import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_background_service_android/flutter_background_service_android.dart';

import 'core/app_config.dart';
import 'core/theme/app_theme.dart';
import 'core/services/location_service.dart';
import 'core/services/map_style_service.dart';
import 'core/services/lane_service.dart';
import 'core/services/background_service.dart';
import 'features/map/presentation/screens/map_screen.dart';
import 'features/splash/presentation/screens/splash_screen.dart';
import 'features/onboarding/presentation/screens/onboarding_screen.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialize background service
  await BackgroundService.initialize();

  // Initialize services
  await LocationService.instance.initialize();
  await MapStyleService.instance.initialize();
  await LaneService.instance.initialize();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LocationService.instance),
        ChangeNotifierProvider(create: (_) => MapStyleService.instance),
        ChangeNotifierProvider(create: (_) => LaneService.instance),
      ],
      child: const AIMapsApp(),
    ),
  );
}

class AIMapsApp extends StatelessWidget {
  const AIMapsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI Maps',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('vi', 'VN'),
        Locale('en', 'US'),
      ],
      locale: const Locale('vi', 'VN'),
      home: const SplashScreen(),
      routes: {
        '/onboarding': (_) => const OnboardingScreen(),
        '/map': (_) => const MapScreen(),
      },
    );
  }
}