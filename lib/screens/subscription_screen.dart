import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../providers/language_provider.dart';
import '../models/user_models.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        return Consumer<LanguageProvider>(
          builder: (context, languageProvider, child) {
            return Scaffold(
              appBar: AppBar(
                title: Text(
                  'Subscription Plans',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
              body: SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Choose Your Plan',
                        style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Unlock premium features and reach your fitness goals faster',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 32),
                      _buildSubscriptionPlans(context, userProvider, languageProvider),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSubscriptionPlans(
    BuildContext context,
    UserProvider userProvider,
    LanguageProvider languageProvider,
  ) {
    final plans = [
      {
        'title': 'Free',
        'price': '\$0/month',
        'description': 'Basic tracking features',
        'features': [
          'Daily calorie tracking',
          'Basic workout logging',
          'Limited statistics',
          'Community support',
        ],
        'color': Colors.grey,
        'tier': SubscriptionTier.free,
      },
      {
        'title': 'Premium',
        'price': '\$9.99/month',
        'description': 'Advanced features for serious athletes',
        'features': [
          'All free features',
          'Advanced analytics',
          'Custom workout plans',
          'Nutrition insights',
          'Priority support',
        ],
        'color': Colors.blue,
        'tier': SubscriptionTier.premium,
      },
      {
        'title': 'Pro',
        'price': '\$19.99/month',
        'description': 'Professional features for elite athletes',
        'features': [
          'All premium features',
          '1-on-1 coaching',
          'Advanced performance tracking',
          'API access',
          'White-label branding',
        ],
        'color': Colors.purple,
        'tier': SubscriptionTier.pro,
      },
    ];

    return Column(
      children: plans.map((plan) {
        final tier = plan['tier'] as SubscriptionTier;
        final isCurrent = userProvider.subscriptionTier == tier;
        final color = plan['color'] as Color;

        return _buildPlanCard(
          context,
          plan: plan,
          isCurrent: isCurrent,
          color: color,
          onUpgrade: () => _handleSubscriptionUpgrade(context, tier, languageProvider),
        );
      }).toList(),
    );
  }

  Widget _buildPlanCard(
    BuildContext context, {
    required Map<String, dynamic> plan,
    required bool isCurrent,
    required Color color,
    required VoidCallback onUpgrade,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: isCurrent ? 8 : 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: isCurrent
            ? BorderSide(color: color, width: 2)
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: isCurrent ? null : onUpgrade,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        plan['title'] as String,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: color,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        plan['price'] as String,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.grey[700],
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  if (isCurrent)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: color, width: 1),
                      ),
                      child: Text(
                        'Current Plan',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: color,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                plan['description'] as String,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: (plan['features'] as List<String>).map((feature) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Icon(
                          Icons.check_circle,
                          size: 18,
                          color: color,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            feature,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isCurrent ? null : onUpgrade,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color,
                    disabledBackgroundColor: Colors.grey[300],
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    isCurrent ? 'Current Plan' : 'Upgrade Now',
                    style: TextStyle(
                      color: isCurrent ? Colors.grey[600] : Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleSubscriptionUpgrade(
    BuildContext context,
    SubscriptionTier tier,
    LanguageProvider languageProvider,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Upgrade Subscription'),
        content: Text(
          'Are you sure you want to upgrade to ${tier.toString().split('.').last} plan?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _processUpgrade(context, tier);
            },
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  void _processUpgrade(BuildContext context, SubscriptionTier tier) {
    // TODO: Implement actual subscription upgrade logic
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Upgrading to ${tier.toString().split('.').last} plan...',
        ),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.green,
      ),
    );
  }
}