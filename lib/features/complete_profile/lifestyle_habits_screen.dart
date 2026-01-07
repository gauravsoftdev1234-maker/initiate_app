// lib/screens/complete_profile/lifestyle_habits_screen.dart
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class LifestyleHabitsScreen extends StatefulWidget {
  final VoidCallback onNext;

  const LifestyleHabitsScreen({super.key, required this.onNext});

  @override
  _LifestyleHabitsScreenState createState() => _LifestyleHabitsScreenState();
}

class _LifestyleHabitsScreenState extends State<LifestyleHabitsScreen> {
  String? _drinkingHabit;
  String? _smokingHabit;
  String? _exerciseHabit;
  List<String> _pets = [];
  int _currentPage = 1; // 1-based index
  final int _totalPages = 3;

  final List<String> _drinkingOptions = [
    'Not for me',
    'Newly teetotal',
    'Sober curious',
    'On special occasions',
    'Socially, at the weekend',
    'Most nights',
  ];

  final List<String> _smokingOptions = [
    'Social smoker',
    'Smoker when drinking',
    'Non-smoker',
    'Smoker',
    'Trying to quit',
  ];

  final List<String> _exerciseOptions = [
    'Every day',
    'Often',
    'Sometimes',
    'Never',
  ];

  final List<String> _petOptions = [
    'Dog',
    'Cat',
    'Reptile',
    'Amphibian',
    'Bird',
    'Fish',
    'Don\'t have, but love',
    'Other',
    'Turtle',
    'Hamster',
    'Rabbit',
    'Pet-free',
    'All the pets',
    'Want a pet',
    'Allergic to pets',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Progress header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () {
                  if (_currentPage > 1) {
                    setState(() {
                      _currentPage--;
                    });
                  }
                },
                icon: Icon(
                  Icons.arrow_back,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                '$_currentPage/$_totalPages',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              IconButton(
                onPressed: () {
                  if (_currentPage < _totalPages) {
                    setState(() {
                      _currentPage++;
                    });
                  } else {
                    widget.onNext();
                  }
                },
                icon: Icon(
                  Icons.arrow_forward,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Text(
            "Let's talk lifestyle habits",
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            "Do their habits match yours? You go first.",
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 30),

          Expanded(
            child: _buildCurrentPage(),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentPage() {
    switch (_currentPage) {
      case 1:
        return _buildPage1();
      case 2:
        return _buildPage2();
      case 3:
        return _buildPage3();
      default:
        return _buildPage1();
    }
  }

  Widget _buildPage1() {
    return ListView(
      children: [
        Text(
          "How often do you drink?",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 20),

        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: _drinkingOptions.map((option) {
            final isSelected = _drinkingHabit == option;
            return _buildHabitChip(
              option,
              isSelected,
                  () {
                setState(() {
                  _drinkingHabit = option;
                });
              },
            );
          }).toList(),
        ),

        const SizedBox(height: 40),

        Text(
          "How often do you smoke?",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 20),

        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: _smokingOptions.map((option) {
            final isSelected = _smokingHabit == option;
            return _buildHabitChip(
              option,
              isSelected,
                  () {
                setState(() {
                  _smokingHabit = option;
                });
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildPage2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Do you exercise?",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 20),

        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: _exerciseOptions.map((option) {
            final isSelected = _exerciseHabit == option;
            return _buildHabitChip(
              option,
              isSelected,
                  () {
                setState(() {
                  _exerciseHabit = option;
                });
              },
            );
          }).toList(),
        ),

        const SizedBox(height: 40),

        Text(
          "Do you have any pets?",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 20),

        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: _petOptions.map((pet) {
            final isSelected = _pets.contains(pet);
            return _buildPetChip(
              pet,
              isSelected,
                  () {
                setState(() {
                  if (isSelected) {
                    _pets.remove(pet);
                  } else {
                    _pets.add(pet);
                  }
                });
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildPage3() {
    return ListView(

      children: [
        Text(
          "Communication Style",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 20),

        _buildCheckboxOption("I stay on WhatsApp all day"),
        _buildCheckboxOption("Big time texter"),
        _buildCheckboxOption("Phone caller"),
        _buildCheckboxOption("Video chatter"),
        _buildCheckboxOption("I'm slow to answer on WhatsApp"),
        _buildCheckboxOption("Bad texter"),
        _buildCheckboxOption("Better in person"),

        const SizedBox(height: 40),

        Text(
          "How do you receive love?",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 20),

        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _buildLoveChip("Thoughtful gestures"),
            _buildLoveChip("Presents"),
            _buildLoveChip("Touch"),
            _buildLoveChip("Compliments"),
            _buildLoveChip("Time together"),
          ],
        ),
      ],
    );
  }

  Widget _buildHabitChip(String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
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
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildPetChip(String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.1) : AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.transparent,
            width: 2,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? AppColors.primary : AppColors.textPrimary,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  Widget _buildCheckboxOption(String label) {
    bool isChecked = false;
    return StatefulBuilder(
      builder: (context, setState) {
        return Row(
          children: [
            Checkbox(
              value: isChecked,
              onChanged: (value) {
                setState(() {
                  isChecked = value ?? false;
                });
              },
              activeColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            Text(
              label,
              style: TextStyle(
                color: AppColors.textPrimary,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildLoveChip(String label) {
    bool isSelected = false;
    return StatefulBuilder(
      builder: (context, setState) {
        return GestureDetector(
          onTap: () {
            setState(() {
              isSelected = !isSelected;
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary.withOpacity(0.1) : AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected ? AppColors.primary : Colors.transparent,
                width: 2,
              ),
            ),
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? AppColors.primary : AppColors.textPrimary,
                fontSize: 13,
              ),
            ),
          ),
        );
      },
    );
  }
}