import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/gradient_button.dart';

class WeightQuestionScreen extends StatefulWidget {
  final VoidCallback onNext;

  const WeightQuestionScreen({super.key, required this.onNext});

  @override
  State<WeightQuestionScreen> createState() => _WeightQuestionScreenState();
}

class _WeightQuestionScreenState extends State<WeightQuestionScreen> {
  double _weight = 70.0;
  String _unit = 'kg';

  @override
  Widget build(BuildContext context) {
    final displayWeight = _unit == 'kg' ? _weight : _weight * 2.20462;
    
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          const Text(
            'What is your weight?',
            style: AppTheme.heading1,
          ),
          const SizedBox(height: 12),
          const Text(
            'This helps us track your progress',
            style: AppTheme.bodyMedium,
          ),
          const SizedBox(height: 60),

          // Weight display
          Center(
            child: Column(
              children: [
                Text(
                  displayWeight.toStringAsFixed(1),
                  style: const TextStyle(
                    fontSize: 72,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primaryGreen,
                  ),
                ),
                Text(
                  _unit,
                  style: AppTheme.heading3.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 60),

          // Slider with scale
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 4,
                    activeTrackColor: AppTheme.primaryGreen,
                    inactiveTrackColor: AppTheme.divider,
                    thumbColor: AppTheme.primaryGreen,
                    thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
                    overlayColor: AppTheme.primaryGreen.withOpacity(0.2),
                    overlayShape: const RoundSliderOverlayShape(overlayRadius: 24),
                  ),
                  child: Slider(
                    value: _weight,
                    min: 30,
                    max: 200,
                    divisions: 170,
                    onChanged: (value) {
                      setState(() {
                        _weight = value;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 8),
                // Scale labels
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '30 kg',
                      style: AppTheme.bodySmall.copyWith(
                        color: AppTheme.textTertiary,
                      ),
                    ),
                    Text(
                      '200 kg',
                      style: AppTheme.bodySmall.copyWith(
                        color: AppTheme.textTertiary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),

          // Unit selector
          Center(
            child: Container(
              decoration: BoxDecoration(
                color: AppTheme.cardBackground,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildUnitButton('kg'),
                  _buildUnitButton('lbs'),
                ],
              ),
            ),
          ),

          const Spacer(),

          // Continue button
          GradientButton(
            text: 'Continue',
            onPressed: () {
              final appState = Provider.of<AppState>(context, listen: false);
              final profile = appState.userProfile;
              profile.weight = _weight;
              appState.updateUserProfile(profile);
              widget.onNext();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildUnitButton(String unit) {
    final isSelected = _unit == unit;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _unit = unit;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
        decoration: BoxDecoration(
          gradient: isSelected ? AppTheme.greenGradient : null,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          unit,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: isSelected ? AppTheme.backgroundColor : AppTheme.textSecondary,
          ),
        ),
      ),
    );
  }
}
