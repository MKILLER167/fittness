import 'package:flutter/material.dart';

class QuickAddFood extends StatelessWidget {
  const QuickAddFood({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.add_circle,
                  color: Theme.of(context).primaryColor,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Text(
                  'Quick Add Food',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'Quickly add common foods to your daily log',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildQuickAddItem(context, 'Apple', '95 cal', Icons.apple),
                _buildQuickAddItem(context, 'Banana', '105 cal', Icons.breakfast_dining),
                _buildQuickAddItem(context, 'Rice', '130 cal', Icons.rice_bowl),
                _buildQuickAddItem(context, 'Chicken', '165 cal', Icons.lunch_dining),
                _buildQuickAddItem(context, 'Eggs', '78 cal', Icons.egg),
                _buildQuickAddItem(context, 'Bread', '80 cal', Icons.bakery_dining),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAddItem(BuildContext context, String name, String calories, IconData icon) {
    return InkWell(
      onTap: () {
        _addFood(context, name, calories);
      },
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

  void _addFood(BuildContext context, String name, String calories) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added $name ($calories) to your log'),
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
}