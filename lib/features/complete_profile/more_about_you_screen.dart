// lib/screens/complete_profile/more_about_you_screen.dart
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class MoreAboutYouScreen extends StatefulWidget {
  final VoidCallback onNext;

  const MoreAboutYouScreen({super.key, required this.onNext});

  @override
  _MoreAboutYouScreenState createState() => _MoreAboutYouScreenState();
}

class _MoreAboutYouScreenState extends State<MoreAboutYouScreen> {
  String? _starSign;
  String? _educationLevel;
  List<String> _loveLanguages = [];
  int _currentPage = 1; // 1-based index
  final int _totalPages = 4;

  final List<String> _starSigns = [
    'Capricorn', 'Aquarius', 'Pisces', 'Aries',
    'Taurus', 'Gemini', 'Cancer', 'Leo',
    'Virgo', 'Libra', 'Scorpio', 'Sagittarius',
  ];

  final List<String> _loveLanguageOptions = [
    'Thoughtful gestures',
    'Presents',
    'Touch',
    'Compliments',
    'Time together',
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
            "What else makes you, you?",
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            "Don't hold back. Authenticity attracts authenticity.",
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
        return _buildCommunicationStylePage();
      case 2:
        return _buildLoveLanguagesPage();
      case 3:
        return _buildEducationPage();
      case 4:
        return _buildStarSignPage();
      default:
        return _buildCommunicationStylePage();
    }
  }

  Widget _buildCommunicationStylePage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "What's your communication style?",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 20),

        _buildCommunicationOption("I stay on WhatsApp all day"),
        _buildCommunicationOption("Big time texter"),
        _buildCommunicationOption("Phone caller"),
        _buildCommunicationOption("Video chatter"),
        _buildCommunicationOption("I'm slow to answer on WhatsApp"),
        _buildCommunicationOption("Bad texter"),
        _buildCommunicationOption("Better in person"),
      ],
    );
  }

  Widget _buildLoveLanguagesPage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
          children: _loveLanguageOptions.map((language) {
            final isSelected = _loveLanguages.contains(language);
            return _buildLoveLanguageChip(
              language,
              isSelected,
                  () {
                setState(() {
                  if (isSelected) {
                    _loveLanguages.remove(language);
                  } else {
                    _loveLanguages.add(language);
                  }
                });
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildEducationPage() {
    return ListView(
      children: [
        Text(
          "What is your education level?",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 20),

        _buildEducationOption("Bachelor degree"),
        _buildEducationOption("At uni"),
        _buildEducationOption("High school"),
        _buildEducationOption("PhD"),
        _buildEducationOption("On a graduate programme"),
        _buildEducationOption("Master degree"),
        _buildEducationOption("Trade school"),
      ],
    );
  }

  Widget _buildStarSignPage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "What's your star sign?",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 20),

        GridView.builder(
          shrinkWrap: true,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.5,
          ),
          itemCount: _starSigns.length,
          itemBuilder: (context, index) {
            final sign = _starSigns[index];
            final isSelected = _starSign == sign;
            return _buildStarSignChip(
              sign,
              isSelected,
                  () {
                setState(() {
                  _starSign = sign;
                });
              },
            );
          },
        ),
      ],
    );
  }

  Widget _buildCommunicationOption(String label) {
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

  Widget _buildLoveLanguageChip(String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.1) : AppColors.surface,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.textDisabled,
            width: 2,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? AppColors.primary : AppColors.textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildEducationOption(String label) {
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
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? AppColors.primary : AppColors.textDisabled,
                      width: 2,
                    ),
                    color: isSelected ? AppColors.primary : Colors.transparent,
                  ),
                  child: isSelected
                      ? const Icon(
                    Icons.check,
                    size: 12,
                    color: Colors.white,
                  )
                      : null,
                ),
                const SizedBox(width: 16),
                Text(
                  label,
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStarSignChip(String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.textDisabled,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : AppColors.textPrimary,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}