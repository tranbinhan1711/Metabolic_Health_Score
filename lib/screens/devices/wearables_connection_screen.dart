import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/gradient_button.dart';

class WearablesConnectionScreen extends StatelessWidget {
  const WearablesConnectionScreen({super.key});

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
                  'Connect Devices',
                  style: AppTheme.heading2,
                ),
              ),

              // Content
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      const Text(
                        'Connected Devices',
                        style: AppTheme.heading3,
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Sync your health data automatically',
                        style: AppTheme.bodyMedium,
                      ),
                      const SizedBox(height: 24),

                      // Apple Watch - Connected
                      _buildDeviceCard(
                        'Apple Watch Series 8',
                        'Connected',
                        Icons.watch,
                        true,
                        'Last synced: 2 minutes ago',
                        Colors.grey,
                      ),
                      const SizedBox(height: 16),

                      // Available Devices
                      const Text(
                        'Available Devices',
                        style: AppTheme.heading3,
                      ),
                      const SizedBox(height: 16),

                      _buildDeviceCard(
                        'Fitbit Charge 6',
                        'Not connected',
                        Icons.fitness_center,
                        false,
                        'Track steps, heart rate, and more',
                        Colors.cyan,
                      ),
                      const SizedBox(height: 16),

                      _buildDeviceCard(
                        'Garmin Venu 3',
                        'Not connected',
                        Icons.watch_outlined,
                        false,
                        'Advanced fitness tracking',
                        Colors.blue,
                      ),
                      const SizedBox(height: 16),

                      _buildDeviceCard(
                        'Oura Ring Gen 3',
                        'Not connected',
                        Icons.circle_outlined,
                        false,
                        'Sleep and recovery tracking',
                        Colors.deepPurple,
                      ),
                      const SizedBox(height: 16),

                      _buildDeviceCard(
                        'Withings Scale',
                        'Not connected',
                        Icons.monitor_weight_outlined,
                        false,
                        'Body composition analysis',
                        Colors.orange,
                      ),
                      const SizedBox(height: 16),

                      _buildDeviceCard(
                        'Samsung Galaxy Watch',
                        'Not connected',
                        Icons.watch_outlined,
                        false,
                        'Comprehensive health tracking',
                        Colors.green,
                      ),
                      const SizedBox(height: 24),

                      // Health apps
                      const Text(
                        'Health Apps',
                        style: AppTheme.heading3,
                      ),
                      const SizedBox(height: 16),

                      _buildAppCard(
                        'Apple Health',
                        'Connected',
                        'apple_health.png',
                        true,
                        const Color(0xFFFF2D55),
                      ),
                      const SizedBox(height: 12),

                      _buildAppCard(
                        'Google Fit',
                        'Not connected',
                        'google_fit.png',
                        false,
                        const Color(0xFF4285F4),
                      ),
                      const SizedBox(height: 12),

                      _buildAppCard(
                        'Strava',
                        'Not connected',
                        'strava.png',
                        false,
                        const Color(0xFFFC4C02),
                      ),
                      const SizedBox(height: 12),

                      _buildAppCard(
                        'MyFitnessPal',
                        'Not connected',
                        'myfitnesspal.png',
                        false,
                        const Color(0xFF0072C6),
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

  Widget _buildDeviceCard(
    String name,
    String status,
    IconData icon,
    bool isConnected,
    String description,
    Color iconColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.cardBackground,
        borderRadius: BorderRadius.circular(20),
        border: isConnected
            ? Border.all(color: AppTheme.primaryGreen, width: 2)
            : Border.all(color: AppTheme.divider.withOpacity(0.5), width: 1),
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
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 28,
            ),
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
                Text(
                  description,
                  style: AppTheme.bodySmall,
                ),
                if (isConnected) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppTheme.primaryGreen,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        status,
                        style: const TextStyle(
                          color: AppTheme.primaryGreen,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          Icon(
            isConnected ? Icons.check_circle : Icons.add_circle_outline,
            color: isConnected ? AppTheme.primaryGreen : AppTheme.textSecondary,
            size: 28,
          ),
        ],
      ),
    );
  }

  Widget _buildAppCard(
    String name,
    String status,
    String logo,
    bool isConnected,
    Color accentColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: isConnected
            ? Border.all(color: AppTheme.primaryGreen, width: 1.5)
            : Border.all(color: AppTheme.divider.withOpacity(0.5), width: 1),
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
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Icon(
                Icons.health_and_safety,
                color: accentColor,
                size: 28,
              ),
            ),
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
                Text(
                  status,
                  style: TextStyle(
                    fontSize: 12,
                    color: isConnected
                        ? AppTheme.primaryGreen
                        : AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: isConnected,
            onChanged: (value) {},
            activeColor: AppTheme.primaryGreen,
          ),
        ],
      ),
    );
  }
}
