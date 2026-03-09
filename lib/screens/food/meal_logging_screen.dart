import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/gradient_button.dart';

class MealLoggingScreen extends StatelessWidget {
  const MealLoggingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.backgroundGradient,
        ),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              // App bar
              SliverAppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                floating: true,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.pop(context),
                ),
                title: const Text(
                  'Food Diary',
                  style: AppTheme.heading2,
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.history),
                    onPressed: () {},
                  ),
                ],
              ),

              // Content
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Date selector
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppTheme.cardBackground,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: AppTheme.divider.withOpacity(0.5),
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.chevron_left),
                              color: AppTheme.primaryGreen,
                              onPressed: () {},
                            ),
                            const Column(
                              children: [
                                Text(
                                  'Today',
                                  style: AppTheme.heading3,
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'March 5, 2026',
                                  style: AppTheme.bodyMedium,
                                ),
                              ],
                            ),
                            IconButton(
                              icon: const Icon(Icons.chevron_right),
                              color: AppTheme.primaryGreen,
                              onPressed: () {},
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Calories summary
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          gradient: AppTheme.greenGradient,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.primaryGreen.withOpacity(0.3),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Text(
                              'Calories Today',
                              style: TextStyle(
                                color: AppTheme.backgroundColor.withOpacity(0.8),
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  '1,847',
                                  style: TextStyle(
                                    fontSize: 48,
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.backgroundColor,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '/ 2,100',
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: AppTheme.backgroundColor.withOpacity(0.7),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'kcal',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: AppTheme.backgroundColor.withOpacity(0.7),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: LinearProgressIndicator(
                                value: 0.88,
                                backgroundColor: AppTheme.backgroundColor.withOpacity(0.3),
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  AppTheme.backgroundColor,
                                ),
                                minHeight: 8,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _buildMacroSummary('Protein', '85g', '120g'),
                                _buildMacroSummary('Carbs', '210g', '250g'),
                                _buildMacroSummary('Fat', '62g', '70g'),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Breakfast
                      const Text(
                        'Breakfast',
                        style: AppTheme.heading3,
                      ),
                      const SizedBox(height: 12),
                      _buildMealCard(
                        'Oatmeal with Berries',
                        '350 kcal',
                        Icons.breakfast_dining,
                        Colors.orange,
                        '7:30 AM',
                      ),
                      _buildMealCard(
                        'Greek Yogurt',
                        '120 kcal',
                        Icons.icecream,
                        Colors.orange,
                        '7:45 AM',
                      ),
                      const SizedBox(height: 8),
                      _buildAddMealButton('Add Breakfast'),
                      const SizedBox(height: 24),

                      // Lunch
                      const Text(
                        'Lunch',
                        style: AppTheme.heading3,
                      ),
                      const SizedBox(height: 12),
                      _buildMealCard(
                        'Grilled Chicken Salad',
                        '450 kcal',
                        Icons.lunch_dining,
                        Colors.green,
                        '12:30 PM',
                      ),
                      _buildMealCard(
                        'Brown Rice',
                        '200 kcal',
                        Icons.rice_bowl,
                        Colors.green,
                        '12:45 PM',
                      ),
                      const SizedBox(height: 8),
                      _buildAddMealButton('Add Lunch'),
                      const SizedBox(height: 24),

                      // Snacks
                      const Text(
                        'Snacks',
                        style: AppTheme.heading3,
                      ),
                      const SizedBox(height: 12),
                      _buildMealCard(
                        'Apple',
                        '95 kcal',
                        Icons.apple,
                        Colors.red,
                        '3:00 PM',
                      ),
                      _buildMealCard(
                        'Almonds (28g)',
                        '164 kcal',
                        Icons.bubble_chart,
                        Colors.red,
                        '4:30 PM',
                      ),
                      const SizedBox(height: 8),
                      _buildAddMealButton('Add Snack'),
                      const SizedBox(height: 24),

                      // Dinner
                      const Text(
                        'Dinner',
                        style: AppTheme.heading3,
                      ),
                      const SizedBox(height: 12),
                      _buildMealCard(
                        'Grilled Salmon',
                        '367 kcal',
                        Icons.dinner_dining,
                        Colors.blue,
                        '7:00 PM',
                      ),
                      _buildMealCard(
                        'Steamed Vegetables',
                        '101 kcal',
                        Icons.eco,
                        Colors.blue,
                        '7:15 PM',
                      ),
                      const SizedBox(height: 8),
                      _buildAddMealButton('Add Dinner'),
                      const SizedBox(height: 32),

                      // Quick add
                      GradientButton(
                        text: 'Scan Barcode',
                        onPressed: () {},
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(
                            color: AppTheme.primaryGreen,
                            width: 2,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 16,
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.camera_alt,
                              color: AppTheme.primaryGreen,
                            ),
                            SizedBox(width: 12),
                            Text(
                              'Take Photo',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.primaryGreen,
                              ),
                            ),
                          ],
                        ),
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

  Widget _buildMacroSummary(String label, String current, String goal) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            color: AppTheme.backgroundColor.withOpacity(0.7),
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          current,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppTheme.backgroundColor,
          ),
        ),
        Text(
          '/ $goal',
          style: TextStyle(
            fontSize: 12,
            color: AppTheme.backgroundColor.withOpacity(0.6),
          ),
        ),
      ],
    );
  }

  Widget _buildMealCard(
    String name,
    String calories,
    IconData icon,
    Color color,
    String time,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: AppTheme.cardGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: AppTheme.bodyLarge.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      calories,
                      style: const TextStyle(
                        color: AppTheme.primaryGreen,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      time,
                      style: AppTheme.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: AppTheme.textSecondary),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildAddMealButton(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.primaryGreen.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.add_circle_outline,
            color: AppTheme.primaryGreen,
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              color: AppTheme.primaryGreen,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
