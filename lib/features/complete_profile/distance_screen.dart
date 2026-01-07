// lib/screens/complete_profile/distance_screen.dart
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';
import '../../core/constants/app_colors.dart';

class DistancePreferenceScreen extends StatefulWidget {
  final VoidCallback onNext;

  const DistancePreferenceScreen({super.key, required this.onNext});

  @override
  _DistancePreferenceScreenState createState() => _DistancePreferenceScreenState();
}

class _DistancePreferenceScreenState extends State<DistancePreferenceScreen> {
  double _distance = 50.0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),

          Text(
            "Your distance preference?",
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            "Use the slider to set the maximum distance you would like potential matches to be located.",
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 60),

          // Distance Display
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.primary.withOpacity(0.2),
              ),
            ),
            child: Column(
              children: [
                Text(
                  'Distance preference',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${_distance.toInt()} mi',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 48,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 60),

          // Slider
          SfSlider(
            min: 1,
            max: 100,
            value: _distance,
            interval: 25,
            showTicks: true,
            showLabels: true,
            enableTooltip: true,
            activeColor: AppColors.primary,
            inactiveColor: AppColors.textDisabled,
            tooltipTextFormatterCallback: (value, formattedText) {
              return '${value.toInt()} mi';
            },
            onChanged: (value) {
              setState(() {
                _distance = value;
              });
            },
          ),

          const SizedBox(height: 30),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '1 mi',
                style: TextStyle(
                  color: AppColors.textSecondary,
                ),
              ),
              Text(
                '100 mi',
                style: TextStyle(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),

          const Spacer(),

          Text(
            "You can change preferences later in Settings",
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,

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
}