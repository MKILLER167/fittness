import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/language_provider.dart';

class WorkoutsScreen extends StatelessWidget {
  const WorkoutsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageProvider>(
      builder: (context, languageProvider, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              languageProvider.t('workouts'),
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildWorkoutOverview(context, languageProvider),
                const SizedBox(height: 24),
                _buildWorkoutCategories(context, languageProvider),
                const SizedBox(height: 24),
                _buildRecentWorkouts(context, languageProvider),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              // TODO: Start workout
            },
            child: const Icon(Icons.play_arrow),
          ),
        );
      },
    );
  }

  Widget _buildWorkoutOverview(BuildContext context, LanguageProvider languageProvider) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              languageProvider.t('start_training'),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildWorkoutStat(
                    context,
                    '15',
                    'Workouts This Month',
                    Icons.fitness_center,
                    Colors.blue,
                    key: const Key('monthly_workouts'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildWorkoutStat(
                    context,
                    '8',
                    'Hours This Month',
                    Icons.access_time,
                    Colors.green,
                    key: const Key('monthly_hours'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildWorkoutStat(
                  context,
                  '12',
                  'Personal Records',
                  Icons.emoji_events,
                  Colors.purple,
                ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildWorkoutStat(
                    context,
                    '5',
                    'Achievements',
                    Icons.military_tech,
                    Colors.orange,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildWorkoutStat(
                    context,
                    '3',
                    'Streak Days',
                    Icons.local_fire_department,
                    Colors.red,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildWorkoutStat(
                    context,
                    '1,250',
                    'Calories\nBurned',
                    Icons.local_fire_department,
                    Colors.orange,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildWorkoutStat(
                    context,
                    '5',
                    'Personal\nRecords',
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

  Widget _buildWorkoutStat(BuildContext context, String value, String label, IconData icon, Color color, {Key? key}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildWorkoutCategories(BuildContext context, LanguageProvider languageProvider) {
    final categories = [
      {
        'title': 'Strength Training',
        'icon': Icons.fitness_center,
        'color': Colors.red,
        'workouts': 12,
      },
      {
        'title': 'Cardio',
        'icon': Icons.directions_run,
        'color': Colors.green,
        'workouts': 8,
      },
      {
        'title': 'Flexibility',
        'icon': Icons.self_improvement,
        'color': Colors.blue,
        'workouts': 6,
      },
      {
        'title': 'Sports',
        'icon': Icons.sports_soccer,
        'color': Colors.orange,
        'workouts': 10,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Workout Categories',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.2,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final category = categories[index];
            return Card(
              child: InkWell(
                onTap: () {
                  // TODO: Navigate to category
                },
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Icon(
                        category['icon'] as IconData,
                        size: 32,
                        color: category['color'] as Color,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        category['title'] as String,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${category['workouts']} workouts',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildRecentWorkouts(BuildContext context, LanguageProvider languageProvider) {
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
                  'Recent Workouts',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                TextButton(
                  onPressed: () {
                    // TODO: View all workouts
                  },
                  child: const Text('View All'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 200,
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 5, // TODO: Get from actual data
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Icon(
                      _getWorkoutIcon(index),
                      color: _getWorkoutColor(index),
                    ),
                    title: Text('Workout ${index + 1}'),
                    subtitle: Text('${45 + index * 5} min • ${200 + index * 20} cal'),
                    trailing: Text('${index + 1}d ago'),
                    onTap: () {
                      // TODO: View workout details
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

  IconData _getWorkoutIcon(int index) {
    final icons = [
      Icons.fitness_center,
      Icons.directions_run,
      Icons.sports_handball,
      Icons.sports_volleyball,
      Icons.sports_basketball,
      Icons.sports_tennis,
    ];
    return icons[index % icons.length];
  }

  Color _getWorkoutColor(int index) {
    final colors = [
      Colors.red,
      Colors.green,
      Colors.blue,
      Colors.orange,
      Colors.purple,
    ];
    return colors[index % colors.length];
  }
}
