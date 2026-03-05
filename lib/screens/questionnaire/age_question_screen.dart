import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/gradient_button.dart';

class AgeQuestionScreen extends StatefulWidget {
  final VoidCallback onNext;

  const AgeQuestionScreen({super.key, required this.onNext});

  @override
  State<AgeQuestionScreen> createState() => _AgeQuestionScreenState();
}

class _AgeQuestionScreenState extends State<AgeQuestionScreen> {
  int _selectedAge = 25;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          const Text(
            'How old are you?',
            style: AppTheme.heading1,
          ),
          const SizedBox(height: 12),
          const Text(
            'This helps us calculate your metabolic rate',
            style: AppTheme.bodyMedium,
          ),
          const SizedBox(height: 60),

          // Age display
          Center(
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppTheme.greenGradient,
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryGreen.withOpacity(0.3),
                    blurRadius: 40,
                    spreadRadius: 10,
                  ),
                ],
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _selectedAge.toString(),
                      style: const TextStyle(
                        fontSize: 64,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.backgroundColor,
                      ),
                    ),
                    const Text(
                      'years old',
                      style: TextStyle(
                        fontSize: 16,
                        color: AppTheme.backgroundColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 60),

          // Age slider
          Slider(
            value: _selectedAge.toDouble(),
            min: 15,
            max: 80,
            divisions: 65,
            activeColor: AppTheme.primaryGreen,
            inactiveColor: AppTheme.cardBackground,
            onChanged: (value) {
              setState(() {
                _selectedAge = value.toInt();
              });
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('15', style: AppTheme.bodyMedium),
              Text('80', style: AppTheme.bodyMedium),
            ],
          ),

          const Spacer(),

          // Continue button
          GradientButton(
            text: 'Continue',
            onPressed: () {
              final appState = Provider.of<AppState>(context, listen: false);
              final profile = appState.userProfile;
              profile.age = _selectedAge;
              appState.updateUserProfile(profile);
              widget.onNext();
            },
          ),
        ],
      ),
    );
  }
}
