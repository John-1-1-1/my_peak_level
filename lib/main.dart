import 'package:flutter/material.dart';
import 'package:my_peak_level/screens/paywall_screen.dart';
import 'theme/app_theme.dart';
import 'screens/onboarding_screen.dart';
import 'screens/home_screen.dart';
import 'services/storage_service.dart'; // Импортируем сервис


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final bool isFirstOpen = await StorageService.isFirstOpen();
  final bool isSubscribed = await StorageService.isSubscribed();

  runApp(PeakLevelApp(
    isFirstOpen: isFirstOpen,
    isSubscribed: isSubscribed,
  ));
}

class PeakLevelApp extends StatelessWidget {
  final bool isFirstOpen;
  final bool isSubscribed;

  const PeakLevelApp({
    super.key,
    required this.isFirstOpen,
    required this.isSubscribed
  });

  @override
  Widget build(BuildContext context) {
    Widget startScreen;

    if (isFirstOpen) {
      startScreen = const OnboardingScreen();
    } else if (!isSubscribed) {
      startScreen = const PaywallScreen();
    } else {
      startScreen = HomeScreen();
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: startScreen,
    );
  }
}