import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'providers/user_provider.dart';
import 'providers/language_provider.dart';
import 'providers/app_state_provider.dart';
import 'models/user_models.dart';
import 'screens/login_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/main_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize SharedPreferences
  final prefs = await SharedPreferences.getInstance();
  final userProvider = UserProvider(prefs);
  final languageProvider = LanguageProvider(prefs);
  final appStateProvider = AppStateProvider(prefs);
  
  runApp(FitTrackerApp(
    userProvider: userProvider,
    languageProvider: languageProvider,
    appStateProvider: appStateProvider,
  ));
}

class FitTrackerApp extends StatelessWidget {
  final UserProvider userProvider;
  final LanguageProvider languageProvider;
  final AppStateProvider appStateProvider;

  const FitTrackerApp({
    super.key,
    required this.userProvider,
    required this.languageProvider,
    required this.appStateProvider,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: userProvider),
        ChangeNotifierProvider.value(value: languageProvider),
        ChangeNotifierProvider.value(value: appStateProvider),
      ],
      child: Consumer<AppStateProvider>(
        builder: (context, appStateProvider, child) {
          return MaterialApp(
            title: 'FitTracker',
            theme: ThemeData.light(),
            darkTheme: ThemeData.dark(),
            themeMode: ThemeMode.system,
            home: _getInitialScreen(appStateProvider),
            debugShowCheckedModeBanner: false,
            routes: {
              '/login': (context) => const LoginScreen(),
              '/onboarding': (context) => const OnboardingScreen(),
              '/main': (context) => const MainScreen(),
            },
          );
        },
      ),
    );
  }

  Widget _getInitialScreen(AppStateProvider appStateProvider) {
    // Check if user is logged in
    if (!userProvider.isLoggedIn) {
      return const LoginScreen();
    }
    
    // Check if user has completed onboarding
    if (appStateProvider.currentState != AppState.app) {
      return const OnboardingScreen();
    }
    
    // User is logged in and has completed onboarding
    return const MainScreen();
  }
}
