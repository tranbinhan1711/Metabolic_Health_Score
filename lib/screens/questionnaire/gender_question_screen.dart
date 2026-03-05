import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state.dart';
import '../../theme/app_theme.dart';
import '../../widgets/gradient_button.dart';

class GenderQuestionScreen extends StatefulWidget {
  final VoidCallback onNext;

  const GenderQuestionScreen({super.key, required this.onNext});

  @override
  State<GenderQuestionScreen> createState() => _GenderQuestionScreenState();
}

class _GenderQuestionScreenState extends State<GenderQuestionScreen> {
  String? _selectedGender;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          const Text(
            'What is your gender?',
            style: AppTheme.heading1,
          ),
          const SizedBox(height: 12),
          const Text(
            'This helps us personalize your experience',
            style: AppTheme.bodyMedium,
          ),
          const SizedBox(height: 40),

          // Gender options
          _buildGenderOption('Male', Icons.male),
          const SizedBox(height: 16),
          _buildGenderOption('Female', Icons.female),
          const SizedBox(height: 16),
          _buildGenderOption('Other', Icons.transgender),

          const Spacer(),

          // Continue button
          GradientButton(
            text: 'Continue',
            onPressed: _selectedGender != null
                ? () {
                    final appState = Provider.of<AppState>(context, listen: false);
                    final profile = appState.userProfile;
                    profile.gender = _selectedGender!;
                    appState.updateUserProfile(profile);
                    widget.onNext();
                  }
                : () {},
          ),
        ],
      ),
    );
  }

  Widget _buildGenderOption(String gender, IconData icon) {
    final isSelected = _selectedGender == gender;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedGender = gender;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: isSelected ? AppTheme.cardGradient : null,
          color: isSelected ? null : AppTheme.cardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppTheme.primaryGreen : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppTheme.primaryGreen.withOpacity(0.2)
                    : AppTheme.backgroundColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: isSelected ? AppTheme.primaryGreen : AppTheme.textSecondary,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            Text(
              gender,
              style: AppTheme.heading3.copyWith(
                color: isSelected ? AppTheme.primaryGreen : AppTheme.textPrimary,
              ),
            ),
            const Spacer(),
            if (isSelected)
              const Icon(
                Icons.check_circle,
                color: AppTheme.primaryGreen,
                size: 28,
              ),
          ],
        ),
      ),
    );
  }
}
