// lib/screens/complete_profile/interests_screen.dart
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class InterestsScreen extends StatefulWidget {
  final VoidCallback onNext;

  const InterestsScreen({super.key, required this.onNext});

  @override
  _InterestsScreenState createState() => _InterestsScreenState();
}

class _InterestsScreenState extends State<InterestsScreen> {
  final List<String> _selectedInterests = [];

  final List<Map<String, dynamic>> _interestOptions = [
    {'value': 'men', 'label': 'Men'},
    {'value': 'women', 'label': 'Women'},
    {'value': 'beyond_binary', 'label': 'Beyond binary'},
    {'value': 'everyone', 'label': 'Everyone'},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),

          Text(
            "Who are you interested in seeing?",
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            "Select all that apply to help us recommend the right people for you.",
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 30),

          // Interest Options
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: _interestOptions.map((option) {
              final isSelected = _selectedInterests.contains(option['value']);
              return _buildInterestChip(
                option['label'],
                isSelected,
                    () {
                  setState(() {
                    if (option['value'] == 'everyone') {
                      // Select "Everyone" clears others
                      _selectedInterests.clear();
                      _selectedInterests.add('everyone');
                    } else {
                      if (isSelected) {
                        _selectedInterests.remove(option['value']);
                      } else {
                        _selectedInterests.add(option['value']);
                        // Remove "Everyone" if it's selected
                        _selectedInterests.remove('everyone');
                      }
                    }
                  });
                },
              );
            }).toList(),
          ),

          const SizedBox(height: 30),



          const Spacer(),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _selectedInterests.isNotEmpty ? widget.onNext : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Next',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInterestChip(String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.textDisabled,
            width: 2,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}