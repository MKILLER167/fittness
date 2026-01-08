import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../providers/language_provider.dart';
import '../models/user_models.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        return Consumer<LanguageProvider>(
          builder: (context, languageProvider, child) {
            return Scaffold(
              appBar: AppBar(
                title: Text(
                  languageProvider.t('stats'),
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
              body: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildProgressOverview(context, userProvider.userStats, languageProvider),
                    const SizedBox(height: 24),
                    _buildWeeklyStats(context, languageProvider),
                    const SizedBox(height: 24),
                    _buildAchievementsSection(context, languageProvider),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildProgressOverview(BuildContext context, UserStats? stats, LanguageProvider languageProvider) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Fitness Progress',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildProgressCard(
                    context,
                    'Level ${stats?.level ?? 1}',
                    '${stats?.totalXP ?? 0} / 1000 XP',
                    0.3,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildProgressCard(
                    context,
                    'Workouts',
                    '${stats?.workoutsCompleted ?? 0} completed',
                    1.0,
                    Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildProgressCard(
                    context,
                    'Achievements',
                    '${stats?.achievements ?? 0} unlocked',
                    0.8,
                    Colors.purple,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildProgressCard(
                    context,
                    'Tiers',
                    '${stats?.tiersUnlocked ?? 0} unlocked',
                    0.6,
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

  Widget _buildProgressCard(BuildContext context, String title, String subtitle, double progress, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              height: 8,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(4),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: progress.clamp(0.0, 1.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeeklyStats(BuildContext context, LanguageProvider languageProvider) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Weekly Statistics',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    context,
                    'Calories Burned',
                    '8,450 cal',
                    Icons.local_fire_department,
                    Colors.orange,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    context,
                    'Active Days',
                    '5 days',
                    Icons.calendar_today,
                    Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    context,
                    'Avg Duration',
                    '45 min',
                    Icons.access_time,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    context,
                    'Personal Best',
                    '12.5 km',
                    Icons.emoji_events,
                    Colors.purple,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 32,
            color: color,
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementsSection(BuildContext context, LanguageProvider languageProvider) {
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
                  'Recent Achievements',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                TextButton(
                  onPressed: () {
                    // TODO: View all achievements
                  },
                  child: Text(languageProvider.t('view_all')),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 200,
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 6, // TODO: Get from actual data
                itemBuilder: (context, index) {
                  final achievements = [
                    {'title': 'First Workout', 'icon': Icons.fitness_center, 'color': Colors.green, 'unlocked': true, 'key': const Key('first_workout')},
                    {'title': 'Week Streak', 'icon': Icons.local_fire_department, 'color': Colors.orange, 'unlocked': true, 'key': const Key('week_streak')},
                    {'title': 'Calorie Master', 'icon': Icons.restaurant_menu, 'color': Colors.blue, 'unlocked': true, 'key': const Key('calorie_master')},
                    {'title': 'Speed Demon', 'icon': Icons.directions_run, 'color': Colors.purple, 'unlocked': true, 'key': const Key('speed_demon')},
                    {'title': 'Champion', 'icon': Icons.emoji_events, 'color': Colors.amber, 'unlocked': true},
                    {'title': 'Legendary', 'icon': Icons.military_tech, 'color': Colors.red, 'unlocked': false},
                  ];
                  
                  final achievement = achievements[index];
                  return ListTile(
                    leading: Icon(
                      achievement['icon'] as IconData,
                      color: achievement['unlocked'] as bool 
                          ? achievement['color'] as Color
                          : Colors.grey,
                    ),
                    title: Text(
                      achievement['title'] as String,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: achievement['unlocked'] as bool 
                            ? achievement['color'] as Color
                            : Colors.grey,
                      ),
                    ),
                    trailing: achievement['unlocked'] as bool
                        ? const Icon(Icons.check_circle, color: Colors.green)
                        : const Icon(Icons.lock, color: Colors.grey),
                    onTap: () {
                      // TODO: View achievement details
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
