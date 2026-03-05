import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/gradient_button.dart';

class HeightQuestionScreen extends StatefulWidget {
  final VoidCallback onNext;

  const HeightQuestionScreen({super.key, required this.onNext});

  @override
  State<HeightQuestionScreen> createState() => _HeightQuestionScreenState();
}

class _HeightQuestionScreenState extends State<HeightQuestionScreen> {
  final TextEditingController _heightController = TextEditingController(text: '170');
  String _unit = 'cm';

  @override
  void dispose() {
    _heightController.dispose();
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
            'What is your height?',
            style: AppTheme.heading1,
          ),
          const SizedBox(height: 12),
          const Text(
            'This helps us calculate your BMI',
            style: AppTheme.bodyMedium,
          ),
          const SizedBox(height: 60),

          // Height input
          Center(
            child: Column(
              children: [
                Container(
                  width: 200,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: TextField(
                    controller: _heightController,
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
                  _buildUnitButton('cm'),
                  _buildUnitButton('ft'),
                ],
              ),
            ),
          ),

          const Spacer(),

          // Continue button
          GradientButton(
            text: 'Continue',
            onPressed: () {
              final height = double.tryParse(_heightController.text) ?? 0;
              if (height > 0) {
                final appState = Provider.of<AppState>(context, listen: false);
                final profile = appState.userProfile;
                profile.height = _unit == 'cm' ? height : height * 30.48;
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
