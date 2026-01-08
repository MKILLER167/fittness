import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../providers/language_provider.dart';
import '../models/user_models.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        return Consumer<LanguageProvider>(
          builder: (context, languageProvider, child) {
            return Scaffold(
              appBar: AppBar(
                title: Text(
                  languageProvider.t('profile'),
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () {
                      // TODO: Edit profile
                    },
                  ),
                ],
              ),
              body: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildProfileHeader(context, userProvider, languageProvider),
                    const SizedBox(height: 24),
                    _buildPersonalInfo(context, userProvider, languageProvider),
                    const SizedBox(height: 24),
                    _buildFitnessGoals(context, userProvider, languageProvider),
                    const SizedBox(height: 24),
                    _buildSubscriptionSection(context, userProvider, languageProvider),
                    const SizedBox(height: 24),
                    _buildSettingsSection(context, languageProvider),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildProfileHeader(BuildContext context, UserProvider userProvider, LanguageProvider languageProvider) {
    final profile = userProvider.user?.profile;
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: Theme.of(context).primaryColor,
              child: profile?.name != null
                  ? Text(
                      profile!.name![0].toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    )
                  : const Icon(Icons.person, color: Colors.white, key: Key('profile_icon')),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    profile?.name ?? languageProvider.t('guest'),
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    profile?.email ?? '',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                  if (profile?.age != null)
                    Text(
                      '${profile!.age} years old',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey[600],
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

  Widget _buildPersonalInfo(BuildContext context, UserProvider userProvider, LanguageProvider languageProvider) {
    final profile = userProvider.user?.profile;
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Personal Information',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            _buildInfoRow(context, 'Height', '${profile?.height ?? 0} cm'),
            _buildInfoRow(context, 'Weight', '${profile?.weight ?? 0} kg'),
            if (profile?.activityLevel != null)
              _buildInfoRow(context, 'Activity Level', _getActivityLevelText(profile!.activityLevel!)),
            if (profile?.goal != null)
              _buildInfoRow(context, 'Goal', _getGoalText(profile!.goal!)),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Colors.grey[600],
              ),
            ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  String _getActivityLevelText(ActivityLevel level) {
    switch (level) {
      case ActivityLevel.sedentary:
        return 'Sedentary';
      case ActivityLevel.light:
        return 'Light Activity';
      case ActivityLevel.moderate:
        return 'Moderate Activity';
      case ActivityLevel.active:
        return 'Active';
      case ActivityLevel.veryActive:
        return 'Very Active';
    }
  }

  String _getGoalText(Goal goal) {
    switch (goal) {
      case Goal.loseWeight:
        return 'Lose Weight';
      case Goal.maintainWeight:
        return 'Maintain Weight';
      case Goal.gainWeight:
        return 'Gain Weight';
      case Goal.buildMuscle:
        return 'Build Muscle';
    }
  }

  Widget _buildFitnessGoals(BuildContext context, UserProvider userProvider, LanguageProvider languageProvider) {
    final profile = userProvider.user?.profile;
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Fitness Goals',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            _buildGoalRow(context, 'Daily Calories', '${profile?.calorieTarget ?? 2000} cal'),
            _buildGoalRow(context, 'Protein', '${profile?.proteinTarget ?? 150}g'),
            _buildGoalRow(context, 'Carbs', '${profile?.carbsTarget ?? 250}g'),
            _buildGoalRow(context, 'Fat', '${profile?.fatTarget ?? 70}g'),
          ],
        ),
      ),
    );
  }

  Widget _buildGoalRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Colors.grey[600],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubscriptionSection(BuildContext context, UserProvider userProvider, LanguageProvider languageProvider) {
    final subscriptionTier = userProvider.subscriptionTier;
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Subscription',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                TextButton(
                  onPressed: () {
                    // TODO: Manage subscription
                  },
                  child: const Text('Manage'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _getSubscriptionColor(subscriptionTier).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _getSubscriptionColor(subscriptionTier).withOpacity(0.3)),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(
                        _getSubscriptionIcon(subscriptionTier),
                        size: 32,
                        color: _getSubscriptionColor(subscriptionTier),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        _getSubscriptionTitle(subscriptionTier),
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: _getSubscriptionColor(subscriptionTier),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _getSubscriptionDescription(subscriptionTier),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // TODO: Upgrade subscription
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _getSubscriptionColor(subscriptionTier),
                      ),
                      child: Text(
                        _getSubscriptionButtonText(subscriptionTier),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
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

  Color _getSubscriptionColor(SubscriptionTier? tier) {
    switch (tier) {
      case SubscriptionTier.free:
        return Colors.grey;
      case SubscriptionTier.premium:
        return Colors.blue;
      case SubscriptionTier.pro:
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  IconData _getSubscriptionIcon(SubscriptionTier? tier) {
    switch (tier) {
      case SubscriptionTier.free:
        return Icons.lock;
      case SubscriptionTier.premium:
        return Icons.star;
      case SubscriptionTier.pro:
        return Icons.diamond;
      default:
        return Icons.lock;
    }
  }

  String _getSubscriptionTitle(SubscriptionTier? tier) {
    switch (tier) {
      case SubscriptionTier.free:
        return 'Free Plan';
      case SubscriptionTier.premium:
        return 'Premium Plan';
      case SubscriptionTier.pro:
        return 'Pro Plan';
      default:
        return 'Free Plan';
    }
  }

  String _getSubscriptionDescription(SubscriptionTier? tier) {
    switch (tier) {
      case SubscriptionTier.free:
        return 'Basic features with limited access';
      case SubscriptionTier.premium:
        return 'Advanced features with personalized plans';
      case SubscriptionTier.pro:
        return 'All features plus premium support';
      default:
        return 'Basic features with limited access';
    }
  }

  String _getSubscriptionButtonText(SubscriptionTier? tier) {
    switch (tier) {
      case SubscriptionTier.free:
        return 'Upgrade to Premium';
      case SubscriptionTier.premium:
        return 'Manage Subscription';
      case SubscriptionTier.pro:
        return 'Manage Subscription';
      default:
        return 'Upgrade to Premium';
    }
  }

  Widget _buildSettingsSection(BuildContext context, LanguageProvider languageProvider) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Settings',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            _buildSettingItem(
              'Notifications',
              'Manage your notifications',
              Icons.notifications,
              () {
                // TODO: Open notification settings
              },
            ),
            _buildSettingItem(
              'Language',
              'Change app language',
              Icons.language,
              () {
                // TODO: Open language settings
              },
            ),
            _buildSettingItem(
              'Theme',
              'Switch between light and dark mode',
              Icons.brightness_6,
              () {
                // TODO: Open theme settings
              },
            ),
            _buildSettingItem(
              'Privacy',
              'Manage your privacy settings',
              Icons.lock,
              () {
                // TODO: Open privacy settings
              },
            ),
            _buildSettingItem(
              'Help',
              'Get help and support',
              Icons.help,
              () {
                // TODO: Open help
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem(String title, String subtitle, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios),
      onTap: onTap,
    );
  }
}
