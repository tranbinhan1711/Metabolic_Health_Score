import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/gradient_button.dart';

class TargetWeightScreen extends StatefulWidget {
  final VoidCallback onNext;

  const TargetWeightScreen({super.key, required this.onNext});

  @override
  State<TargetWeightScreen> createState() => _TargetWeightScreenState();
}

class _TargetWeightScreenState extends State<TargetWeightScreen> {
  final TextEditingController _targetWeightController = TextEditingController(text: '65');
  String _unit = 'kg';

  @override
  void dispose() {
    _targetWeightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          const Text(
            'Your current weight?',
            style: AppTheme.heading1,
          ),
          const SizedBox(height: 12),
          const Text(
            'Set a realistic goal for your journey',
            style: AppTheme.bodyMedium,
          ),
          const SizedBox(height: 40),

          // Current vs Target
          Consumer<AppState>(
            builder: (context, appState, child) {
              return Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.cardBackground,
                  borderRadius: BorderRadius.circular(20),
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
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        const Text(
                          'Current',
                          style: AppTheme.bodyMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${appState.userProfile.weight.toStringAsFixed(1)} kg',
                          style: AppTheme.heading2,
                        ),
                      ],
                    ),
                    const Icon(
                      Icons.arrow_forward,
                      color: AppTheme.primaryGreen,
                      size: 32,
                    ),
                    Column(
                      children: [
                        const Text(
                          'Target',
                          style: AppTheme.bodyMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${_targetWeightController.text} kg',
                          style: AppTheme.heading2.copyWith(
                            color: AppTheme.primaryGreen,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 40),

          // Target weight input
          Center(
            child: Column(
              children: [
                const Text(
                  'Target Weight',
                  style: AppTheme.bodyLarge,
                ),
                const SizedBox(height: 20),
                Container(
                  width: 200,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: TextField(
                    controller: _targetWeightController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 64,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryGreen,
                    ),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      filled: false,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,1}')),
                    ],
                    onChanged: (value) {
                      setState(() {});
                    },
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
            text: 'Complete',
            onPressed: () {
              final targetWeight = double.tryParse(_targetWeightController.text) ?? 0;
              if (targetWeight > 0) {
                final appState = Provider.of<AppState>(context, listen: false);
                final profile = appState.userProfile;
                profile.targetWeight = _unit == 'kg' ? targetWeight : targetWeight * 0.453592;
                appState.updateUserProfile(profile);
                widget.onNext();
              }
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
