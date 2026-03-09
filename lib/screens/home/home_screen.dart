import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:math' as math;
import '../../providers/app_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/metric_card.dart';
import '../sleep/sleep_detail_screen.dart';
import '../weight/weight_tracking_screen.dart';
import '../ai/ai_messages_screen.dart';
import '../food/meal_logging_screen.dart';
import '../workout/workout_tracking_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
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
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Good Morning',
                    style: AppTheme.bodyMedium.copyWith(fontSize: 14),
                  ),
                  const Text(
                    'John Doe',
                    style: AppTheme.heading3,
                  ),
                ],
              ),
                actions: [
                IconButton(
                  icon: const Icon(Icons.chat_bubble_outline),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AIMessagesScreen(),
                      ),
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.notifications_outlined),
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
                    // Daily Calorie Circle
                    const CalorieCircleWidget(),
                    const SizedBox(height: 24),

                    // Metrics Grid
                    const Text(
                      'Today\'s Metrics',
                      style: AppTheme.heading3,
                    ),
                    const SizedBox(height: 16),
                    
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const MealLoggingScreen(),
                                ),
                              );
                            },
                            child: MetricCard(
                              icon: Icons.local_fire_department,
                              title: 'Calories',
                              value: '1,847',
                              unit: 'kcal',
                              color: AppTheme.primaryGreen,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const WorkoutTrackingScreen(),
                                ),
                              );
                            },
                            child: MetricCard(
                              icon: Icons.directions_walk,
                              title: 'Steps',
                              value: '8,432',
                              unit: 'steps',
                              color: Colors.blue,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const SleepDetailScreen(),
                                ),
                              );
                            },
                            child: MetricCard(
                              icon: Icons.nightlight_round,
                              title: 'Sleep',
                              value: '7.5',
                              unit: 'hours',
                              color: Colors.purple,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const WeightTrackingScreen(),
                                ),
                              );
                            },
                            child: MetricCard(
                              icon: Icons.monitor_weight,
                              title: 'Weight',
                              value: '68.5',
                              unit: 'kg',
                              color: Colors.cyan,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Health Score
                    const HealthScoreCard(),
                    const SizedBox(height: 24),

                    // Quick Actions
                    const Text(
                      'Quick Actions',
                      style: AppTheme.heading3,
                    ),
                    const SizedBox(height: 16),
                    
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const MealLoggingScreen(),
                                ),
                              );
                            },
                            child: _buildQuickAction(
                              context,
                              Icons.restaurant,
                              'Log Meal',
                              Colors.orange,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const WorkoutTrackingScreen(),
                                ),
                              );
                            },
                            child: _buildQuickAction(
                              context,
                              Icons.fitness_center,
                              'Workout',
                              Colors.red,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAction(BuildContext context, IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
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
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: AppTheme.bodyLarge,
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios,
            color: AppTheme.textSecondary,
            size: 16,
          ),
        ],
      ),
    );
  }
}

class CalorieCircleWidget extends StatelessWidget {
  const CalorieCircleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, child) {
        final consumed = 1847.0;
        final target = appState.healthData.targetCalories;
        final percentage = (consumed / target).clamp(0.0, 1.0);

        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppTheme.cardBackground,
            borderRadius: BorderRadius.circular(24),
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
          child: Column(
            children: [
              const Text(
                'Daily Calorie',
                style: AppTheme.heading3,
              ),
              const SizedBox(height: 24),
              
              // Circular progress
              SizedBox(
                width: 220,
                height: 220,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Background circle
                    SizedBox(
                      width: 220,
                      height: 220,
                      child: CircularProgressIndicator(
                        value: 1.0,
                        strokeWidth: 20,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppTheme.cardBackground,
                        ),
                      ),
                    ),
                    // Progress circle
                    SizedBox(
                      width: 220,
                      height: 220,
                      child: CustomPaint(
                        painter: GradientCircularProgressPainter(
                          progress: percentage,
                          strokeWidth: 20,
                        ),
                      ),
                    ),
                    // Center text
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          consumed.toStringAsFixed(0),
                          style: const TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryGreen,
                          ),
                        ),
                        const Text(
                          'kcal consumed',
                          style: AppTheme.bodyMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${target.toStringAsFixed(0)} kcal goal',
                          style: AppTheme.bodySmall,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              
              // Macros breakdown
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildMacro('Protein', '85g', '120g', 0.71, AppTheme.caloriesColor),
                  _buildMacro('Carbs', '210g', '300g', 0.70, AppTheme.secondary),
                  _buildMacro('Fat', '62g', '80g', 0.78, AppTheme.warningColor),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMacro(String label, String value, String goal, double progress, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: AppTheme.cardBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppTheme.divider.withOpacity(0.5),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            // Value with color
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            // Label
            Text(
              label,
              style: AppTheme.bodySmall.copyWith(
                color: AppTheme.textSecondary,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getMacroIcon(String label) {
    switch (label) {
      case 'Protein':
        return Icons.egg_outlined;
      case 'Carbs':
        return Icons.grain;
      case 'Fat':
        return Icons.water_drop_outlined;
      default:
        return Icons.circle;
    }
  }
}

class GradientCircularProgressPainter extends CustomPainter {
  final double progress;
  final double strokeWidth;

  GradientCircularProgressPainter({
    required this.progress,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;
    
    // 1. Vẽ background circle (vòng mờ)
    final bgPaint = Paint()
      ..color = AppTheme.primary.withOpacity(0.15)
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    
    canvas.drawCircle(center, radius, bgPaint);
    
    // 2. Vẽ progress arc (vòng gradient)
    final rect = Offset.zero & size;
    final gradient = const SweepGradient(
      colors: [
        AppTheme.primary,
        AppTheme.primaryDark,
        AppTheme.primary,
      ],
      stops: [0.0, 0.5, 1.0],
      startAngle: 0.0,
      endAngle: math.pi * 2,
    );

    final progressPaint = Paint()
      ..shader = gradient.createShader(rect)
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    const startAngle = -math.pi / 2;
    final sweepAngle = 2 * math.pi * progress;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class HealthScoreCard extends StatelessWidget {
  const HealthScoreCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.cardBackground, AppTheme.secondaryBackground],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppTheme.softShadow,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Metabolic Health Score',
                  style: AppTheme.heading3,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Text(
                      '85',
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryGreen,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryGreen.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'Excellent',
                        style: TextStyle(
                          color: AppTheme.primaryGreen,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Keep up the great work!',
                  style: AppTheme.bodyMedium,
                ),
              ],
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios,
            color: AppTheme.textSecondary,
          ),
        ],
      ),
    );
  }
}
