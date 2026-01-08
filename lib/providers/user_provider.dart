import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/user_models.dart';

class UserProvider extends ChangeNotifier {
  final SharedPreferences _prefs;
  User? _user;
  UserStats? _userStats;

  UserProvider(this._prefs) {
    _loadUser();
    _loadUserStats();
  }

  User? get user => _user;
  UserStats? get userStats => _userStats;
  bool get isLoggedIn => _user != null;
  bool get isGuest => _user?.isGuest ?? false;
  SubscriptionTier get subscriptionTier => _user?.subscriptionTier ?? SubscriptionTier.free;

  void _loadUser() {
    final userJson = _prefs.getString('user');
    if (userJson != null) {
      try {
        _user = User.fromJson(jsonDecode(userJson));
        notifyListeners();
      } catch (e) {
        debugPrint('Error loading user: $e');
      }
    }
  }

  void _loadUserStats() {
    final userStatsJson = _prefs.getString('userStats');
    if (userStatsJson != null) {
      try {
        _userStats = UserStats.fromJson(jsonDecode(userStatsJson));
        notifyListeners();
      } catch (e) {
        debugPrint('Error loading user stats: $e');
        _userStats = UserStats(
          totalXP: 0,
          level: 1,
          achievements: 0,
          workoutsCompleted: 0,
          tiersUnlocked: 0,
          currentStreak: 0,
          caloriesBurned: 0,
        );
      }
    } else {
      _userStats = UserStats(
        totalXP: 0,
        level: 1,
        achievements: 0,
        workoutsCompleted: 0,
        tiersUnlocked: 0,
        currentStreak: 0,
        caloriesBurned: 0,
      );
    }
  }

  Future<bool> login(String email, String password, {bool isGoogleAuth = false, bool isGuest = false}) async {
    try {
      // Simulate login logic
      final user = User(
        email: isGuest ? 'guest@fittracker.com' : email,
        isOnboarded: false,
        authMethod: isGoogleAuth ? AuthMethod.google : (isGuest ? AuthMethod.guest : AuthMethod.email),
        isGuest: isGuest,
        subscriptionTier: SubscriptionTier.free,
      );

      _user = user;
      await _saveUser();
      await _prefs.setBool('isLoggedIn', true);
      
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Login error: $e');
      return false;
    }
  }

  Future<bool> completeOnboarding(UserProfile profile) async {
    if (_user == null) return false;

    try {
      _user = User(
        email: _user!.email,
        isOnboarded: true,
        profile: profile,
        authMethod: _user!.authMethod,
        displayName: profile.name,
        isGuest: _user!.isGuest,
        subscriptionTier: _user!.subscriptionTier,
        subscriptionExpiry: _user!.subscriptionExpiry,
      );

      await _saveUser();
      await _prefs.setBool('isOnboarded', true);
      
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Onboarding error: $e');
      return false;
    }
  }

  Future<bool> updateSubscription(SubscriptionTier tier) async {
    if (_user == null) return false;

    try {
      _user = User(
        email: _user!.email,
        isOnboarded: _user!.isOnboarded,
        profile: _user!.profile,
        authMethod: _user!.authMethod,
        displayName: _user!.displayName,
        isGuest: _user!.isGuest,
        subscriptionTier: tier,
        subscriptionExpiry: _user!.subscriptionExpiry,
      );
      await _saveUser();
      
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Subscription update error: $e');
      return false;
    }
  }

  Future<void> logout() async {
    _user = null;
    _userStats = null;
    await _prefs.remove('user');
    await _prefs.remove('userStats');
    await _prefs.remove('isLoggedIn');
    await _prefs.remove('isOnboarded');
    
    notifyListeners();
  }

  Future<void> _saveUser() async {
    if (_user != null) {
      await _prefs.setString('user', jsonEncode(_user!.toJson()));
    }
  }

  Future<void> _saveUserStats() async {
    if (_userStats != null) {
      await _prefs.setString('userStats', jsonEncode(_userStats!.toJson()));
    }
  }

  void updateUserStats({
    int? totalXP,
    int? level,
    int? achievements,
    int? workoutsCompleted,
    int? tiersUnlocked,
  }) {
    if (_userStats != null) {
      _userStats = UserStats(
        totalXP: totalXP ?? _userStats!.totalXP,
        level: level ?? _userStats!.level,
        achievements: achievements ?? _userStats!.achievements,
        workoutsCompleted: workoutsCompleted ?? _userStats!.workoutsCompleted,
        tiersUnlocked: tiersUnlocked ?? _userStats!.tiersUnlocked,
        currentStreak: _userStats!.currentStreak,
        caloriesBurned: _userStats!.caloriesBurned,
      );
      _saveUserStats();
      notifyListeners();
    }
  }

  bool canAccessPremiumFeature(String featureName) {
    final tier = subscriptionTier;
    if (tier == SubscriptionTier.premium || tier == SubscriptionTier.pro) {
      return true;
    }
    return false;
  }

  bool canAccessProFeature(String featureName) {
    return subscriptionTier == SubscriptionTier.pro;
  }
}
