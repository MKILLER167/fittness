import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/navigation_provider.dart';
import '../providers/language_provider.dart';

class BottomNavigation extends StatelessWidget {
  const BottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<NavigationProvider>(
      builder: (context, navigationProvider, child) {
        return Consumer<LanguageProvider>(
          builder: (context, languageProvider, child) {
            return BottomNavigationBar(
              currentIndex: navigationProvider.currentIndex,
              onTap: navigationProvider.setCurrentIndex,
              type: BottomNavigationBarType.fixed,
              items: [
                BottomNavigationBarItem(
                  icon: const Icon(Icons.home, key: Key('home_nav')),
                  label: languageProvider.t('home'),
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.restaurant_menu),
                  label: languageProvider.t('meals'),
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.fitness_center),
                  label: languageProvider.t('workouts'),
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.bar_chart),
                  label: languageProvider.t('stats'),
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.person),
                  label: languageProvider.t('profile'),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
