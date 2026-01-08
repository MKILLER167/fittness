import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/language_provider.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageProvider>(
      builder: (context, languageProvider, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              languageProvider.t('meals'),
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildNutritionOverview(context, languageProvider),
                const SizedBox(height: 24),
                _buildQuickAddSection(context, languageProvider),
                const SizedBox(height: 24),
                _buildRecentMeals(context, languageProvider),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              _showAddFoodDialog(context, languageProvider);
            },
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }

  Widget _buildNutritionOverview(BuildContext context, LanguageProvider languageProvider) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              languageProvider.t('nutrition_tracker'),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Text(
              languageProvider.t('track_meals_reach_goals'),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 16),
            // Use GridView for better responsiveness
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.5,
              children: [
                _buildNutritionItem(context, 'Calories', '1,850 / 2,000', '92.5%', Colors.blue),
                _buildNutritionItem(context, 'Protein', '120g / 150g', '80%', Colors.green),
                _buildNutritionItem(context, 'Carbs', '200g / 250g', '88%', Colors.orange),
                _buildNutritionItem(context, 'Fat', '65g / 70g', '92.8%', Colors.red),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNutritionItem(BuildContext context, String label, String value, String percentage, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            percentage,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAddSection(BuildContext context, LanguageProvider languageProvider) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              languageProvider.t('quick_add_food'),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildQuickAddItem('Apple', '95 cal', Icons.apple, () {
                  _addQuickFood(context, 'Apple', 95);
                }),
                _buildQuickAddItem('Banana', '105 cal', Icons.breakfast_dining, () {
                  _addQuickFood(context, 'Banana', 105);
                }),
                _buildQuickAddItem('Rice', '130 cal', Icons.rice_bowl, () {
                  _addQuickFood(context, 'Rice', 130);
                }),
                _buildQuickAddItem('Chicken', '165 cal', Icons.lunch_dining, () {
                  _addQuickFood(context, 'Chicken', 165);
                }),
                _buildQuickAddItem('Eggs', '78 cal', Icons.egg, () {
                  _addQuickFood(context, 'Eggs', 78);
                }),
                _buildQuickAddItem('Bread', '80 cal', Icons.bakery_dining, () {
                  _addQuickFood(context, 'Bread', 80);
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAddItem(String name, String calories, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 20,
              color: Colors.grey[700],
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
                Text(
                  calories,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentMeals(BuildContext context, LanguageProvider languageProvider) {
    // Mock data for recent meals
    final recentMeals = [
      {'name': 'Breakfast Bowl', 'calories': 450, 'time': '2h ago'},
      {'name': 'Grilled Chicken Salad', 'calories': 380, 'time': '4h ago'},
      {'name': 'Protein Shake', 'calories': 250, 'time': '6h ago'},
      {'name': 'Pasta with Vegetables', 'calories': 520, 'time': '8h ago'},
      {'name': 'Greek Yogurt', 'calories': 150, 'time': '10h ago'},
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
                  languageProvider.t('recent_meals'),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                TextButton(
                  onPressed: () {
                    _viewAllMeals(context);
                  },
                  child: Text(languageProvider.t('view_all')),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: recentMeals.length,
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) {
                final meal = recentMeals[index];
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(vertical: 4),
                  leading: CircleAvatar(
                    backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
                    child: Icon(
                      Icons.restaurant,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                  title: Text(
                    meal['name'] as String,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  subtitle: Text('${meal['calories']} calories'),
                  trailing: Text(
                    meal['time'] as String,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                  onTap: () {
                    _viewMealDetails(context, meal['name'] as String);
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showAddFoodDialog(BuildContext context, LanguageProvider languageProvider) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(languageProvider.t('add_food_coming_soon')),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _addQuickFood(BuildContext context, String foodName, int calories) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added $foodName ($calories cal)'),
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            // TODO: Implement undo functionality
          },
        ),
      ),
    );
  }

  void _viewAllMeals(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('View all meals coming soon'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _viewMealDetails(BuildContext context, String mealName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Viewing details for $mealName'),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}