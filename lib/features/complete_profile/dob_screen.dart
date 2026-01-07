// lib/screens/complete_profile/dob_screen.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../core/constants/app_colors.dart';

class DateOfBirthScreen extends StatefulWidget {
  final VoidCallback onNext;

  const DateOfBirthScreen({super.key, required this.onNext});

  @override
  _DateOfBirthScreenState createState() => _DateOfBirthScreenState();
}

class _DateOfBirthScreenState extends State<DateOfBirthScreen> {
  DateTime? _selectedDate;
  final List<String> _days = List.generate(31, (index) => (index + 1).toString().padLeft(2, '0'));
  final List<String> _months = List.generate(12, (index) => (index + 1).toString().padLeft(2, '0'));
  final List<String> _years = List.generate(100, (index) => (DateTime.now().year - 18 - index).toString());

  String _selectedDay = '01';
  String _selectedMonth = '01';
  String _selectedYear = '1997';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),

          Text(
            "Your b-day?",
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: 40),

          // Date Picker
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildDatePicker('Day', _days, _selectedDay, (value) {
                setState(() {
                  _selectedDay = value;
                });
              }),

              Text(
                '/',
                style: TextStyle(
                  fontSize: 32,
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w300,
                ),
              ),

              _buildDatePicker('Month', _months, _selectedMonth, (value) {
                setState(() {
                  _selectedMonth = value;
                });
              }),

              Text(
                '/',
                style: TextStyle(
                  fontSize: 32,
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w300,
                ),
              ),

              _buildDatePicker('Year', _years, _selectedYear, (value) {
                setState(() {
                  _selectedYear = value;
                });
              }),
            ],
          ),

          const SizedBox(height: 40),

          Text(
            "Your profile shows your age, not your date of birth.",
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
          ),

          const Spacer(),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                // Calculate age
                final age = DateTime.now().year - int.parse(_selectedYear);
                if (age >= 18) {
                  widget.onNext();
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('You must be at least 18 years old'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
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

  Widget _buildDatePicker(String label, List<String> options, String selected, Function(String) onChanged) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 80,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selected,
              icon: Icon(
                Icons.keyboard_arrow_down,
                color: AppColors.textSecondary,
              ),
              isExpanded: true,
              items: options.map((value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(
                    value,
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) onChanged(value);
              },
            ),
          ),
        ),
      ],
    );
  }
}