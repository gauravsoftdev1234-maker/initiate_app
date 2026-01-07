// lib/screens/complete_profile/looking_for_screen.dart
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class LookingForScreen extends StatefulWidget {
  final VoidCallback onNext;

  const LookingForScreen({super.key, required this.onNext});

  @override
  _LookingForScreenState createState() => _LookingForScreenState();
}

class _LookingForScreenState extends State<LookingForScreen> {
  String? _selectedOption;

  final List<Map<String, dynamic>> _options = [
    {
      'value': 'long_term',
      'label': 'Long-term partner',
      'description': 'Looking for a committed relationship',
    },
    {
      'value': 'long_term_short_ok',
      'label': 'Long-term, but short-term OK',
      'description': 'Open to committed relationship, but also casual dating',
    },
    {
      'value': 'short_term_long_ok',
      'label': 'Short-term, but long-term OK',
      'description': 'Prefer casual dating, but open to relationships',
    },
    {
      'value': 'short_term',
      'label': 'Short-term fun',
      'description': 'Looking for casual dating or hookups',
    },
    {
      'value': 'new_friends',
      'label': 'New friends',
      'description': 'Want to expand social circle',
    },
    {
      'value': 'figuring_out',
      'label': 'Still figuring it out',
      'description': 'Not sure what I\'m looking for yet',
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
            "What are you looking for?",
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            "All good if it changes. There's something for everyone.",
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 30),

          // Options Grid
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.2,
              ),
              itemCount: _options.length,
              itemBuilder: (context, index) {
                final option = _options[index];
                final isSelected = _selectedOption == option['value'];
                return _buildLookingForOption(
                  option['label'],
                  option['description'],
                  isSelected,
                      () {
                    setState(() {
                      _selectedOption = option['value'];
                    });
                  },
                );
              },
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _selectedOption != null ? widget.onNext : null,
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

  Widget _buildLookingForOption(String label, String description, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.1) : AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.textDisabled,
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w600,

              ),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,

              ),
            ),
          ],
        ),
      ),
    );
  }
}