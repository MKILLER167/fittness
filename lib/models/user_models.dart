enum AppState {
  login,
  onboarding,
  app,
  subscription,
}

enum SubscriptionTier {
  free,
  premium,
  pro,
}

enum ActivityLevel {
  sedentary,
  light,
  moderate,
  active,
  veryActive,
}

enum Goal {
  loseWeight,
  maintainWeight,
  gainWeight,
  buildMuscle,
}

enum AuthMethod {
  email,
  google,
  guest,
}

class UserProfile {
  String? name;
  String? email;
  int? age;
  double? height;
  double? weight;
  ActivityLevel? activityLevel;
  Goal? goal;
  int? calorieTarget;
  int? targetCalories;
  int? proteinTarget;
  int? carbsTarget;
  int? fatTarget;
  String? language;
  String? fitnessLevel;

  UserProfile({
    this.name,
    this.email,
    this.age,
    this.height,
    this.weight,
    this.activityLevel,
    this.goal,
    this.calorieTarget,
    this.targetCalories,
    this.proteinTarget,
    this.carbsTarget,
    this.fatTarget,
    this.language,
    this.fitnessLevel,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'age': age,
      'height': height,
      'weight': weight,
      'activityLevel': activityLevel?.name,
      'goal': goal?.name,
      'calorieTarget': calorieTarget,
      'targetCalories': targetCalories,
      'proteinTarget': proteinTarget,
      'carbsTarget': carbsTarget,
      'fatTarget': fatTarget,
      'language': language,
      'fitnessLevel': fitnessLevel,
    };
  }

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      name: json['name'],
      email: json['email'],
      age: json['age'],
      height: json['height']?.toDouble(),
      weight: json['weight']?.toDouble(),
      activityLevel: json['activityLevel'] != null 
          ? ActivityLevel.values.firstWhere((e) => e.name == json['activityLevel'])
          : null,
      goal: json['goal'] != null 
          ? Goal.values.firstWhere((e) => e.name == json['goal'])
          : null,
      calorieTarget: json['calorieTarget'],
      targetCalories: json['targetCalories'],
      proteinTarget: json['proteinTarget'],
      carbsTarget: json['carbsTarget'],
      fatTarget: json['fatTarget'],
      language: json['language'],
      fitnessLevel: json['fitnessLevel'],
    );
  }
}

class User {
  String email;
  bool isOnboarded;
  UserProfile? profile;
  AuthMethod? authMethod;
  String? displayName;
  bool? isGuest;
  SubscriptionTier? subscriptionTier;
  String? subscriptionExpiry;

  User({
    required this.email,
    required this.isOnboarded,
    this.profile,
    this.authMethod,
    this.displayName,
    this.isGuest,
    this.subscriptionTier,
    this.subscriptionExpiry,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'isOnboarded': isOnboarded,
      'profile': profile?.toJson(),
      'authMethod': authMethod?.name,
      'displayName': displayName,
      'isGuest': isGuest,
      'subscriptionTier': subscriptionTier?.name,
      'subscriptionExpiry': subscriptionExpiry,
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      email: json['email'] ?? '',
      isOnboarded: json['isOnboarded'] ?? false,
      profile: json['profile'] != null ? UserProfile.fromJson(json['profile']) : null,
      authMethod: json['authMethod'] != null 
          ? AuthMethod.values.firstWhere((e) => e.name == json['authMethod'])
          : null,
      displayName: json['displayName'],
      isGuest: json['isGuest'],
      subscriptionTier: json['subscriptionTier'] != null 
          ? SubscriptionTier.values.firstWhere((e) => e.name == json['subscriptionTier'])
          : null,
      subscriptionExpiry: json['subscriptionExpiry'],
    );
  }
}

class UserStats {
  int totalXP;
  int level;
  int achievements;
  int workoutsCompleted;
  int tiersUnlocked;
  int currentStreak;
  int caloriesBurned;

  UserStats({
    required this.totalXP,
    required this.level,
    required this.achievements,
    required this.workoutsCompleted,
    required this.tiersUnlocked,
    this.currentStreak = 0,
    this.caloriesBurned = 0,
  });

  Map<String, dynamic> toJson() {
    return {
      'totalXP': totalXP,
      'level': level,
      'achievements': achievements,
      'workoutsCompleted': workoutsCompleted,
      'tiersUnlocked': tiersUnlocked,
      'currentStreak': currentStreak,
      'caloriesBurned': caloriesBurned,
    };
  }

  factory UserStats.fromJson(Map<String, dynamic> json) {
    return UserStats(
      totalXP: json['totalXP'] ?? 0,
      level: json['level'] ?? 1,
      achievements: json['achievements'] ?? 0,
      workoutsCompleted: json['workoutsCompleted'] ?? 0,
      tiersUnlocked: json['tiersUnlocked'] ?? 0,
      currentStreak: json['currentStreak'] ?? 0,
      caloriesBurned: json['caloriesBurned'] ?? 0,
    );
  }
}

class NavigationMessages {
  static const Map<String, Map<String, String>> messages = {
    'workouts': {
      'en': 'Opening Workout Hub',
      'ar': 'فتح مركز التمارين',
    },
    'diet-plans': {
      'en': 'Opening Diet Plans',
      'ar': 'فتح خطط الحمية',
    },
    'workout-splits': {
      'en': 'Opening Workout Splits',
      'ar': 'فتح تقسيمات التمرين',
    },
    'strength': {
      'en': 'Opening Strength Training',
      'ar': 'فتح تدريب القوة',
    },
    'compare': {
      'en': 'Opening Progress Compare',
      'ar': 'فتح مقارنة التقدم',
    },
    'social': {
      'en': 'Opening Social Hub',
      'ar': 'فتح المجتمع',
    },
    'achievements': {
      'en': 'Opening Achievements',
      'ar': 'فتح الإنجازات',
    },
    'stats': {
      'en': 'Opening Fitness Stats',
      'ar': 'فتح الإحصائيات',
    },
    'guide': {
      'en': 'Opening Fitness Guide',
      'ar': 'فتح الدليل',
    },
  };
}

class StorageKeys {
  static const String user = 'fittracker_user';
  static const String userStats = 'fittracker_user_stats';
  static const String darkMode = 'darkMode';
}
