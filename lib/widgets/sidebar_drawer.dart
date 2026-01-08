import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../providers/language_provider.dart';

class SidebarDrawer extends StatelessWidget {
  const SidebarDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        return Consumer<LanguageProvider>(
          builder: (context, languageProvider, child) {
            return Drawer(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildDrawerHeader(context, userProvider, languageProvider),
                  const Divider(),
                  _buildMenuItem(Icons.home, languageProvider.t('home'), () {
                    // TODO: Navigate to home
                  }),
                  _buildMenuItem(Icons.restaurant_menu, languageProvider.t('meals'), () {
                    // TODO: Navigate to meals
                  }),
                  _buildMenuItem(Icons.fitness_center, languageProvider.t('workouts'), () {
                    // TODO: Navigate to workouts
                  }),
                  _buildMenuItem(Icons.bar_chart, languageProvider.t('stats'), () {
                    // TODO: Navigate to stats
                  }),
                  const Divider(),
                  _buildMenuItem(Icons.settings, languageProvider.t('settings'), () {
                    // TODO: Navigate to settings
                  }),
                  const Divider(),
                  _buildMenuItem(Icons.help, languageProvider.t('help'), () {
                    // TODO: Show help
                  }),
                  const Divider(),
                  _buildMenuItem(Icons.logout, languageProvider.t('logout'), () {
                    userProvider.logout();
                  }),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildDrawerHeader(BuildContext context, UserProvider userProvider, LanguageProvider languageProvider) {
    return UserAccountsDrawerHeader(
      accountName: Text(userProvider.user?.profile?.name ?? languageProvider.t('guest')),
      accountEmail: Text(userProvider.user?.email ?? ''),
      currentAccountPicture: CircleAvatar(
        backgroundColor: Theme.of(context).primaryColor,
        child: userProvider.user?.profile?.name != null
            ? Text(
                userProvider.user!.profile!.name![0].toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              )
            : const Icon(Icons.person, color: Colors.white),
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: onTap,
    );
  }
}
