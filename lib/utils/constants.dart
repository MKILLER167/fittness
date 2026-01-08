class AppConstants {
  static const String appName = 'FitTracker';
  static const String appVersion = '1.0.0';
  
  // Storage keys
  static const String userKey = 'fittracker_user';
  static const String userStatsKey = 'fittracker_user_stats';
  static const String darkModeKey = 'dark_mode';
  static const String languageKey = 'language';
  static const String isLoggedInKey = 'is_logged_in';
  static const String isOnboardedKey = 'is_onboarded';
  
  // Navigation
  static const int homeIndex = 0;
  static const int mealsIndex = 1;
  static const int workoutsIndex = 2;
  static const int statsIndex = 3;
  static const int profileIndex = 4;
  
  // Default values
  static const int defaultCalorieTarget = 2000;
  static const int defaultProteinTarget = 150;
  static const int defaultCarbsTarget = 250;
  static const int defaultFatTarget = 70;
  
  // Animation durations
  static const Duration shortAnimationDuration = Duration(milliseconds: 200);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 300);
  static const Duration longAnimationDuration = Duration(milliseconds: 500);
}
