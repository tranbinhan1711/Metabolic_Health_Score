import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/gradient_button.dart';

class PremiumScreen extends StatelessWidget {
  const PremiumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.backgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Close button
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      // Premium icon
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [Colors.orange, Colors.deepOrange],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.orange.withOpacity(0.5),
                              blurRadius: 40,
                              spreadRadius: 10,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.workspace_premium,
                          size: 60,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Title
                      const Text(
                        'Unlock Premium',
                        style: AppTheme.heading1,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Get unlimited access to all features',
                        style: AppTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 40),

                      // Features list
                      _buildFeature(
                        Icons.analytics_outlined,
                        'Advanced Analytics',
                        'Get detailed insights into your health metrics',
                      ),
                      const SizedBox(height: 16),
                      _buildFeature(
                        Icons.restaurant_menu,
                        'Meal Planning',
                        'Personalized meal plans based on your goals',
                      ),
                      const SizedBox(height: 16),
                      _buildFeature(
                        Icons.fitness_center,
                        'Workout Programs',
                        'Access to exclusive workout routines',
                      ),
                      const SizedBox(height: 16),
                      _buildFeature(
                        Icons.support_agent,
                        'Priority Support',
                        '24/7 customer support from our team',
                      ),
                      const SizedBox(height: 16),
                      _buildFeature(
                        Icons.cloud_sync,
                        'Cloud Sync',
                        'Sync your data across all devices',
                      ),
                      const SizedBox(height: 16),
                      _buildFeature(
                        Icons.block,
                        'Ad-Free Experience',
                        'Enjoy the app without any advertisements',
                      ),
                      const SizedBox(height: 40),

                      // Pricing cards
                      _buildPricingCard(
                        'Monthly',
                        '\$9.99',
                        'per month',
                        false,
                      ),
                      const SizedBox(height: 16),
                      _buildPricingCard(
                        'Yearly',
                        '\$79.99',
                        'per year (Save 33%)',
                        true,
                      ),
                      const SizedBox(height: 32),

                      // Subscribe button
                      GradientButton(
                        text: 'Start Free Trial',
                        onPressed: () {},
                      ),
                      const SizedBox(height: 16),
                      
                      const Text(
                        '7 days free, then \$79.99/year',
                        style: AppTheme.bodySmall,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Cancel anytime',
                        style: AppTheme.bodySmall,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeature(IconData icon, String title, String description) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            gradient: AppTheme.greenGradient,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppTheme.backgroundColor, size: 24),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTheme.bodyLarge.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: AppTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPricingCard(String title, String price, String period, bool isPopular) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: isPopular
            ? const LinearGradient(
                colors: [Color(0xFF00FF87), Color(0xFF0A4A2E)],
              )
            : AppTheme.cardGradient,
        borderRadius: BorderRadius.circular(20),
        border: isPopular
            ? Border.all(color: AppTheme.primaryGreen, width: 2)
            : null,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isPopular)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'MOST POPULAR',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                const SizedBox(height: 8),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isPopular
                        ? AppTheme.backgroundColor
                        : AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  period,
                  style: TextStyle(
                    fontSize: 12,
                    color: isPopular
                        ? AppTheme.backgroundColor.withOpacity(0.8)
                        : AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Text(
            price,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: isPopular ? AppTheme.backgroundColor : AppTheme.primaryGreen,
            ),
          ),
        ],
      ),
    );
  }
}
