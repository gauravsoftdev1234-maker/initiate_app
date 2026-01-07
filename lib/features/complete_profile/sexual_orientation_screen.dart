// lib/screens/complete_profile/sexual_orientation_screen.dart
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class SexualOrientationScreen extends StatefulWidget {
  final VoidCallback onNext;

  const SexualOrientationScreen({super.key, required this.onNext});

  @override
  _SexualOrientationScreenState createState() => _SexualOrientationScreenState();
}

class _SexualOrientationScreenState extends State<SexualOrientationScreen> {
  final List<String> _selectedOrientations = [];
  bool _showOnProfile = false;

  final List<Map<String, dynamic>> _orientations = [
    {
      'value': 'straight',
      'label': 'Straight',
      'description': 'A person who is exclusively attracted to members of the opposite gender',
    },
    {
      'value': 'gay',
      'label': 'Gay',
      'description': 'An umbrella term used to describe someone who is attracted to members of their gender',
    },
    {
      'value': 'lesbian',
      'label': 'Lesbian',
      'description': 'A woman who is emotionally, romantically, or sexually attracted to other women',
    },
    {
      'value': 'bisexual',
      'label': 'Bisexual',
      'description': 'A person who has potential for emotional, romantic or sexual attraction to people of more than one gender',
    },
    {
      'value': 'queer',
      'label': 'Queer',
      'description': 'An umbrella term used to express a spectrum of sexual orientations and genders',
    },
    {
      'value': 'bicurious',
      'label': 'Bicurious',
      'description': 'Exploring attraction to more than one gender',
    },
    {
      'value': 'aromantic',
      'label': 'Aromantic',
      'description': 'A person who does not experience romantic attraction',
    },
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
            "What's your sexual orientation?",
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            "Select all that describe you to reflect your identity.",
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 30),

          // Orientation Options
          Expanded(
            child: ListView(
              children: _orientations.map((orientation) {
                final isSelected = _selectedOrientations.contains(orientation['value']);
                return _buildOrientationOption(
                  orientation['label'],
                  orientation['description'],
                  isSelected,
                      () {
                    setState(() {
                      if (isSelected) {
                        _selectedOrientations.remove(orientation['value']);
                      } else {
                        _selectedOrientations.add(orientation['value']);
                      }
                    });
                  },
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 20),

          // Not listed option
          TextButton(
            onPressed: () {
              // Show custom input for orientation
            },
            child: Text(
              'Not listed? Tell us what\'s missing.',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(height: 20),



          // Show orientation on profile toggle
          Row(
            children: [
              Checkbox(
                value: _showOnProfile,
                onChanged: (value) {
                  setState(() {
                    _showOnProfile = value ?? false;
                  });
                },
                activeColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Show sexual orientation on profile',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _selectedOrientations.isNotEmpty ? widget.onNext : null,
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

  Widget _buildOrientationOption(String label, String description, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.1) : AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.textDisabled,
                  width: 2,
                ),
                color: isSelected ? AppColors.primary : Colors.transparent,
              ),
              child: isSelected
                  ? const Icon(
                Icons.check,
                size: 14,
                color: Colors.white,
              )
                  : null,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}