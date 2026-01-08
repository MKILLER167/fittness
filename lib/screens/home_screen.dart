import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../providers/language_provider.dart';
import '../widgets/feature_card.dart';
import '../widgets/achievement_badge.dart';
import '../models/user_models.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        return Consumer<LanguageProvider>(
          builder: (context, languageProvider, child) {
            final userProfile = userProvider.user?.profile;
            final userStats = userProvider.userStats;
            final greeting = _getGreeting(languageProvider);
            
            return Scaffold(
              appBar: AppBar(
                title: Text(
                  greeting,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.notifications),
                    onPressed: () {
                      _showNotifications(context, languageProvider);
                    },
                  ),
                ],
              ),
              body: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildWelcomeSection(context, greeting, userProfile, userStats, languageProvider),
                    const SizedBox(height: 24),
                    _buildStatsSection(context, userStats, languageProvider),
                    const SizedBox(height: 24),
                    _buildFeaturesSection(context, languageProvider),
                    const SizedBox(height: 24),
                    _buildRecentActivity(context, languageProvider),
                  ],
                ),
              ),
              floatingActionButton: FloatingActionButton(
                onPressed: () {
                  _navigateToAddFood(context, languageProvider);
                },
                child: const Icon(Icons.add),
              ),
            );
          },
        );
      },
    );
  }

  String _getGreeting(LanguageProvider languageProvider) {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return languageProvider.t('good_morning');
    } else if (hour < 17) {
      return languageProvider.t('good_afternoon');
    } else {
      return languageProvider.t('good_evening');
    }
  }

  Widget _buildWelcomeSection(
    BuildContext context,
    String greeting,
    UserProfile? profile,
    UserStats? stats,
    LanguageProvider languageProvider,
  ) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        greeting,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        profile?.name ?? languageProvider.t('guest'),
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
                  child: Icon(
                    Icons.person,
                    size: 32,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
              ],
            ),
            if (stats != null) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.local_fire_department,
                      color: Colors.orange,
                      size: 20,
                      key: Key('fire_icon'),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${stats.currentStreak} ${languageProvider.t('day_streak')}',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStatsSection(BuildContext context, UserStats? stats, LanguageProvider languageProvider) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              languageProvider.t('your_progress'),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildStatItem(
                    context,
                    '${stats?.achievements ?? 0}',
                    languageProvider.t('achievements'),
                    Icons.emoji_events,
                    Colors.amber,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatItem(
                    context,
                    '${stats?.workoutsCompleted ?? 0}',
                    languageProvider.t('workouts'),
                    Icons.fitness_center,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatItem(
                    context,
                    '${stats?.caloriesBurned ?? 0}',
                    languageProvider.t('calories'),
                    Icons.local_fire_department,
                    Colors.orange,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context,
    String value,
    String label,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: 28,
            color: color,
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturesSection(BuildContext context, LanguageProvider languageProvider) {
    final features = [
      {
        'icon': Icons.fitness_center,
        'title': languageProvider.t('professional_workout_plans'),
        'description': languageProvider.t('workout_plans_by_experts'),
        'color': Colors.blue,
      },
      {
        'icon': Icons.restaurant_menu,
        'title': languageProvider.t('nutrition_tracker'),
        'description': languageProvider.t('track_meals_reach_goals'),
        'color': Colors.green,
      },
      {
        'icon': Icons.people,
        'title': languageProvider.t('join_challenges'),
        'description': languageProvider.t('compete_with_others'),
        'color': Colors.purple,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          languageProvider.t('start_training'),
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: features.length,
          itemBuilder: (context, index) {
            final feature = features[index];
            return FeatureCard(
              icon: feature['icon'] as IconData,
              title: feature['title'] as String,
              description: feature['description'] as String,
              color: feature['color'] as Color,
              onTap: () {
                _navigateToFeature(context, feature['title'] as String);
              },
            );
          },
        ),
      ],
    );
  }

  Widget _buildRecentActivity(BuildContext context, LanguageProvider languageProvider) {
    // Mock achievement data
    final achievements = [
      {
        'title': languageProvider.t('first_workout'),
        'description': languageProvider.t('completed_first_workout'),
        'icon': Icons.fitness_center,
        'unlocked': true,
      },
      {
        'title': languageProvider.t('week_warrior'),
        'description': languageProvider.t('workout_7_days_straight'),
        'icon': Icons.emoji_events,
        'unlocked': true,
      },
      {
        'title': languageProvider.t('nutrition_master'),
        'description': languageProvider.t('track_meals_30_days'),
        'icon': Icons.restaurant,
        'unlocked': false,
      },
    ];

    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  languageProvider.t('recent_achievements'),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                TextButton(
                  onPressed: () {
                    _navigateToAchievements(context);
                  },
                  child: Text(languageProvider.t('view_all')),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: achievements.length,
              separatorBuilder: (context, index) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final achievement = achievements[index];
                return AchievementBadge(
                  title: achievement['title'] as String,
                  description: achievement['description'] as String,
                  icon: achievement['icon'] as IconData,
                  isUnlocked: achievement['unlocked'] as bool,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showNotifications(BuildContext context, LanguageProvider languageProvider) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(languageProvider.t('notifications_coming_soon')),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _navigateToAddFood(BuildContext context, LanguageProvider languageProvider) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(languageProvider.t('add_food_coming_soon')),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _navigateToFeature(BuildContext context, String featureName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$featureName coming soon'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _navigateToAchievements(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('View all achievements coming soon'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}