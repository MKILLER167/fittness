import 'package:flutter/material.dart';

class FloatingActionButtons extends StatelessWidget {
  final int currentIndex;
  final Function(int) onNavigate;

  const FloatingActionButtons({
    super.key,
    required this.currentIndex,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FloatingActionButton(
          heroTag: "add_food",
          onPressed: () => onNavigate(1), // Navigate to meals
          backgroundColor: Colors.green,
          child: const Icon(Icons.add, key: Key('add_button')),
        ),
        const SizedBox(height: 16),
        FloatingActionButton(
          heroTag: "add_workout",
          onPressed: () => onNavigate(2), // Navigate to workouts
          backgroundColor: Colors.blue,
          child: const Icon(Icons.fitness_center),
        ),
        const SizedBox(height: 16),
        FloatingActionButton(
          heroTag: "view_stats",
          onPressed: () => onNavigate(3), // Navigate to stats
          backgroundColor: Colors.orange,
          child: const Icon(Icons.bar_chart),
        ),
      ],
    );
  }
}
