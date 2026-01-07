// lib/screens/complete_profile/complete_profile_screen.dart
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:initiate/features/complete_profile/dob_screen.dart' show DateOfBirthScreen;
import 'package:initiate/features/complete_profile/photo_verification_screen.dart';
import 'package:initiate/features/complete_profile/photos_screen.dart';
import 'package:initiate/features/complete_profile/sexual_orientation_screen.dart' show SexualOrientationScreen;
import 'package:initiate/features/complete_profile/welcome_screen.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/StorageService.dart';
import 'bio_screen.dart';
import 'contact_permission_screen.dart';
import 'distance_screen.dart';
import 'education_screen.dart';
import 'gender_screen.dart';
import 'interests_screen.dart';
import 'interests_selection_screen.dart';
import 'lifestyle_habits_screen.dart';
import 'location_permission_screen.dart';
import 'looking_for_screen.dart';
import 'more_about_you_screen.dart';
import 'name_screen.dart';


class CompleteProfileScreen extends StatefulWidget {
  const CompleteProfileScreen({super.key});

  @override
  _CompleteProfileScreenState createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  final PageController _pageController = PageController();
  final StorageService _storageService = StorageService();
  int _currentPage = 0;
  String _userName = '';
  String _selectedName = '';

  @override
  void initState() {
    super.initState();
    _loadUserName();
  }

  Future<void> _loadUserName() async {
    _userName = await _storageService.getMobileNumber() ?? '';
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Progress Indicator
            _buildProgressIndicator(),

            // Page View
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (page) {
                  setState(() {
                    _currentPage = page;
                  });
                },
                children: [
                  NameScreen(
                    onNext: (name) {
                      _selectedName = name;
                      _nextPage();
                    },
                  ),
                  WelcomeScreen(
                    name: _selectedName,
                    onNext: () => _nextPage(),
                  ),
                  DateOfBirthScreen(onNext: () => _nextPage()),
                  GenderScreen(onNext: () => _nextPage()),
                  SexualOrientationScreen(onNext: () => _nextPage()),
                  InterestsScreen(onNext: () => _nextPage()),
                  LookingForScreen(onNext: () => _nextPage()),
                  PhotosScreen(onNext: () => _nextPage()),
                  LocationPermissionScreen(onNext: () => _nextPage()),
                  EducationScreen(onNext: () => _nextPage()),
                  LifestyleHabitsScreen(onNext: () => _nextPage()),
                  DistancePreferenceScreen(onNext: () => _nextPage()),
                  MoreAboutYouScreen(onNext: () => _nextPage()),
                  InterestsSelectionScreen(onNext: () => _nextPage()),
                  BioScreen(onNext: () => _nextPage()),
                  ContactPermissionScreen(onNext: () => _nextPage()),
                  PhotoVerificationScreen(onNext: () => _completeProfile()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressIndicator() {
    final totalPages = 17; // Total number of screens
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        children: [
          LinearProgressIndicator(
            value: (_currentPage + 1) / totalPages,
            backgroundColor: AppColors.surface,
            color: AppColors.primary,
            minHeight: 4,
            borderRadius: BorderRadius.circular(2),
          ),
          const SizedBox(height: 8),
          Text(
            '${_currentPage + 1}/$totalPages',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  void _nextPage() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  Future<void> _completeProfile() async {
    // Save profile completion status
    await _storageService.saveProfileCompletionStatus(true);

    // Navigate to home
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}