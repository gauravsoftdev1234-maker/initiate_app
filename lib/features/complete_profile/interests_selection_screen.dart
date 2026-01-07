// lib/screens/complete_profile/interests_selection_screen.dart
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class InterestsSelectionScreen extends StatefulWidget {
  final VoidCallback onNext;

  const InterestsSelectionScreen({super.key, required this.onNext});

  @override
  _InterestsSelectionScreenState createState() => _InterestsSelectionScreenState();
}

class _InterestsSelectionScreenState extends State<InterestsSelectionScreen> {
  final List<String> _selectedInterests = [];

  final Map<String, List<String>> _interestCategories = {
    'Creativity': [
      'Poetry', 'Sneakers', 'Freelancing',
      'Photography', 'Choir', 'Cosplay',
      'Content Creation', 'Vintage fashion',
      'Investing', 'Singing', 'Language Exchange',
      'Writing', 'Literature', 'NFTs', 'Tattoos',
      'Painting', 'Upcycling', 'Entrepreneurship',
      'Acapella', 'Musical Instrument', 'Musical Writing',
      'Dancing', 'Exchange Program', 'Art', 'Real Estate',
      'Drawing', 'Blogging',
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),

          Text(
            "What are you into?",
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            "Add up to 10 interests to your profile to help you find people who share what you love.",
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 20),

          // Selected count
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${_selectedInterests.length}/10 selected',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Category Header
          Text(
            'Creativity',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 15),

          // Interests Grid
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 2.5,
              ),
              itemCount: _interestCategories['Creativity']!.length,
              itemBuilder: (context, index) {
                final interest = _interestCategories['Creativity']![index];
                final isSelected = _selectedInterests.contains(interest);
                final canSelect = _selectedInterests.length < 10 || isSelected;

                return _buildInterestChip(
                  interest,
                  isSelected,
                  canSelect,
                      () {
                    if (!canSelect && !isSelected) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('You can select up to 10 interests'),
                          backgroundColor: Colors.orange,
                        ),
                      );
                      return;
                    }

                    setState(() {
                      if (isSelected) {
                        _selectedInterests.remove(interest);
                      } else {
                        _selectedInterests.add(interest);
                      }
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
              onPressed: widget.onNext,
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

  Widget _buildInterestChip(String label, bool isSelected, bool canSelect, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary
              : (canSelect ? AppColors.surface : AppColors.surface.withOpacity(0.5)),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.textDisabled,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? Colors.white : AppColors.textPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}