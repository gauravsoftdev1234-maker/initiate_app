import 'dart:async';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:pinput/pinput.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_images.dart';

import '../../core/services/AuthService.dart';
import '../../core/services/StorageService.dart';
import '../../widgets/custom_button.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});
//
//   @override
//   _LoginScreenState createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _phoneController = TextEditingController();
//   final _otpController = TextEditingController();
//   bool _isOtpSent = false;
//   bool _isLoading = false;
//   int _resendTimer = 60;
//   bool _canResend = false;
//   Timer? _timer;
//   final AuthService _authService = AuthService();
//   final StorageService _storageService = StorageService();
//
//   @override
//   void initState() {
//     super.initState();
//     _checkExistingLogin();
//   }
//
//   Future<void> _checkExistingLogin() async {
//     final isLoggedIn = await _storageService.isLoggedIn();
//     if (isLoggedIn && mounted) {
//       _navigateBasedOnProfileCompletion();
//     }
//   }
//
//   @override
//   void dispose() {
//     _phoneController.dispose();
//     _otpController.dispose();
//     _timer?.cancel();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final screenHeight = MediaQuery.of(context).size.height;
//     final screenWidth = MediaQuery.of(context).size.width;
//
//     return Scaffold(
//       body: Container(
//         height: screenHeight,
//         width: screenWidth,
//         decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
//         child: SafeArea(
//           child: SingleChildScrollView(
//             physics: const ClampingScrollPhysics(),
//             child: ConstrainedBox(
//               constraints: BoxConstraints(
//                 minHeight:
//                 screenHeight - MediaQuery.of(context).padding.vertical,
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(20),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     SizedBox(height: screenHeight * 0.02),
//
//                     // Welcome Text
//                     Text(
//                       'Welcome Back!',
//                       style: Theme.of(context).textTheme.displayLarge?.copyWith(
//                         fontSize: screenWidth * 0.09,
//                         fontWeight: FontWeight.w800,
//                         color: AppColors.textPrimary,
//                       ),
//                     ),
//
//                     SizedBox(height: screenHeight * 0.01),
//
//                     Text(
//                       'Sign in to continue your dating journey',
//                       style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                         color: AppColors.textSecondary,
//                         fontSize: screenWidth * 0.035,
//                       ),
//                     ),
//
//                     SizedBox(height: screenHeight * 0.05),
//
//                     // OTP Form
//                     Form(
//                       key: _formKey,
//                       child: Column(
//                         children: [
//                           // Phone Number Field
//                           if (!_isOtpSent) ...[
//                             _buildPhoneField(),
//                             SizedBox(height: screenHeight * 0.04),
//
//                             // Send OTP Button
//                             CustomButton(
//                               onPressed: _sendOtp,
//                               text: 'Send OTP',
//                               suffixIcon: Iconsax.arrow_right_3,
//                               isLoading: _isLoading,
//                             ),
//                           ] else ...[
//                             // OTP Field
//                             _buildOtpField(),
//                             SizedBox(height: screenHeight * 0.02),
//
//                             // Resend OTP Text
//                             _buildResendOtpText(),
//                             SizedBox(height: screenHeight * 0.04),
//
//                             // Verify OTP Button
//                             CustomButton(
//                               onPressed: _verifyOtp,
//                               text: 'Verify OTP',
//                               suffixIcon: Iconsax.arrow_right_3,
//                               isLoading: _isLoading,
//                             ),
//                           ],
//
//                           SizedBox(height: screenHeight * 0.04),
//                         ],
//                       ),
//                     ),
//
//                     SizedBox(height: screenHeight * 0.05),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildPhoneField() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           'Mobile Number',
//           style: TextStyle(
//             color: AppColors.textPrimary,
//             fontSize: 14,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//
//         const SizedBox(height: 8),
//
//         TextFormField(
//           controller: _phoneController,
//           keyboardType: TextInputType.phone,
//           maxLength: 10,
//           validator: (value) {
//             if (value == null || value.isEmpty) {
//               return 'Please enter your mobile number';
//             }
//             if (value.length != 10) {
//               return 'Please enter a valid 10-digit mobile number';
//             }
//             if (!RegExp(r'^[6-9]\d{9}$').hasMatch(value)) {
//               return 'Please enter a valid Indian mobile number';
//             }
//             return null;
//           },
//           style: TextStyle(color: AppColors.textPrimary),
//           decoration: InputDecoration(
//             hintText: 'Enter your 10-digit mobile number',
//             hintStyle: TextStyle(color: AppColors.textDisabled),
//             prefixIcon: Container(
//               width: 90,
//               padding: const EdgeInsets.only(left: 20),
//               child: Row(
//                 children: [
//                   const Icon(Iconsax.call, color: AppColors.textSecondary),
//                   const SizedBox(width: 10),
//                   Text(
//                     '+91',
//                     style: TextStyle(
//                       color: AppColors.textPrimary,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             filled: true,
//             fillColor: AppColors.surface,
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(16),
//               borderSide: BorderSide.none,
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(16),
//               borderSide: BorderSide(color: AppColors.primary, width: 2),
//             ),
//             contentPadding: const EdgeInsets.symmetric(
//               horizontal: 20,
//               vertical: 18,
//             ),
//             counterText: '',
//           ),
//         ),
//
//         const SizedBox(height: 10),
//
//         Text(
//           'We will send a 4-digit OTP to this number',
//           style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildOtpField() {
//     final defaultPinTheme = PinTheme(
//       width: 56,
//       height: 56,
//       textStyle: TextStyle(
//         fontSize: 24,
//         color: AppColors.textPrimary,
//         fontWeight: FontWeight.w600,
//       ),
//       decoration: BoxDecoration(
//         color: AppColors.surface,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: AppColors.textDisabled),
//       ),
//     );
//
//     final focusedPinTheme = defaultPinTheme.copyDecorationWith(
//       border: Border.all(color: AppColors.primary),
//       borderRadius: BorderRadius.circular(12),
//     );
//
//     final submittedPinTheme = defaultPinTheme.copyDecorationWith(
//       color: AppColors.surface,
//       border: Border.all(color: AppColors.primary),
//       borderRadius: BorderRadius.circular(12),
//     );
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               'Enter 4-digit OTP',
//               style: TextStyle(
//                 color: AppColors.textPrimary,
//                 fontSize: 14,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             GestureDetector(
//               onTap: () {
//                 setState(() {
//                   _isOtpSent = false;
//                   _otpController.clear();
//                 });
//               },
//               child: Row(
//                 children: [
//                   Icon(Iconsax.edit, size: 16, color: AppColors.primary),
//                   const SizedBox(width: 4),
//                   Text(
//                     'Change number',
//                     style: TextStyle(
//                       color: AppColors.primary,
//                       fontSize: 12,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//
//         const SizedBox(height: 16),
//
//         Pinput(
//           length: 4,
//           controller: _otpController,
//           focusNode: FocusNode(),
//           defaultPinTheme: defaultPinTheme,
//           focusedPinTheme: focusedPinTheme,
//           submittedPinTheme: submittedPinTheme,
//           validator: (value) {
//             if (value == null || value.isEmpty) {
//               return 'Please enter OTP';
//             }
//             if (value.length != 4) {
//               return 'OTP must be 4 digits';
//             }
//             if (!RegExp(r'^\d{4}$').hasMatch(value)) {
//               return 'OTP must contain only numbers';
//             }
//             return null;
//           },
//           pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
//           showCursor: true,
//           onCompleted: (pin) {
//             // Auto-validate when OTP is complete
//             _verifyOtp();
//           },
//         ),
//
//         const SizedBox(height: 8),
//
//         Text(
//           'OTP sent to +91 ${_phoneController.text}',
//           style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildResendOtpText() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Text(
//           "Didn't receive OTP? ",
//           style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
//         ),
//         if (_canResend)
//           TextButton(
//             onPressed: _resendOtp,
//             child: Text(
//               'Resend OTP',
//               style: TextStyle(
//                 color: AppColors.primary,
//                 fontWeight: FontWeight.w600,
//                 fontSize: 13,
//               ),
//             ),
//           )
//         else
//           Text(
//             'Resend OTP in $_resendTimer seconds',
//             style: TextStyle(color: AppColors.textDisabled, fontSize: 13),
//           ),
//       ],
//     );
//   }
//
//   void _sendOtp() async {
//     if (_formKey.currentState!.validate() && !_isLoading) {
//       setState(() {
//         _isLoading = true;
//       });
//
//       final result = await _authService.sendOtp(_phoneController.text);
//
//       setState(() {
//         _isLoading = false;
//       });
//
//       if (result['success'] == true && mounted) {
//         setState(() {
//           _isOtpSent = true;
//           _resendTimer = 60;
//           _canResend = false;
//         });
//
//         _startResendTimer();
//
//         // Show success message
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('OTP sent to ${_phoneController.text}'),
//             backgroundColor: AppColors.primary,
//             behavior: SnackBarBehavior.floating,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(10),
//             ),
//           ),
//         );
//       } else {
//         // Show error message
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(result['message'] ?? 'Failed to send OTP'),
//             backgroundColor: Colors.red,
//             behavior: SnackBarBehavior.floating,
//           ),
//         );
//       }
//     }
//   }
//
//   void _verifyOtp() async {
//     if (_isLoading) return;
//
//     // Manual validation for OTP
//     if (_otpController.text.isEmpty) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('Please enter OTP'),
//             backgroundColor: Colors.red,
//             behavior: SnackBarBehavior.floating,
//           ),
//         );
//       }
//       return;
//     }
//
//     if (_otpController.text.length != 4) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('OTP must be 4 digits'),
//             backgroundColor: Colors.red,
//             behavior: SnackBarBehavior.floating,
//           ),
//         );
//       }
//       return;
//     }
//
//     if (!RegExp(r'^\d{4}$').hasMatch(_otpController.text)) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('OTP must contain only numbers'),
//             backgroundColor: Colors.red,
//             behavior: SnackBarBehavior.floating,
//           ),
//         );
//       }
//       return;
//     }
//
//     setState(() {
//       _isLoading = true;
//     });
//
//     final result = await _authService.verifyOtp(
//       _phoneController.text,
//       _otpController.text,
//     );
//
//     setState(() {
//       _isLoading = false;
//     });
//
//     if (result['success'] == true && mounted) {
//       // Save token and user data
//       await _storageService.saveToken(result['token']!);
//       await _storageService.saveMobileNumber(_phoneController.text);
//       await _storageService.saveProfileCompletionStatus(
//         result['isProfileCompleted'] ?? false,
//       );
//
//       // Clear timer
//       _timer?.cancel();
//
//       // Show success message
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(result['message'] ?? 'Login successful'),
//           backgroundColor: Colors.green,
//           behavior: SnackBarBehavior.floating,
//         ),
//       );
//
//       // Navigate based on profile completion
//       _navigateBasedOnProfileCompletion();
//     } else {
//       // Show error message
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(result['message'] ?? 'OTP verification failed'),
//           backgroundColor: Colors.red,
//           behavior: SnackBarBehavior.floating,
//         ),
//       );
//     }
//   }
//
//   void _resendOtp() async {
//     if (_canResend && !_isLoading) {
//       setState(() {
//         _isLoading = true;
//       });
//
//       final result = await _authService.sendOtp(_phoneController.text);
//
//       setState(() {
//         _isLoading = false;
//       });
//
//       if (result['success'] == true && mounted) {
//         setState(() {
//           _resendTimer = 60;
//           _canResend = false;
//           _otpController.clear(); // Clear previous OTP
//         });
//
//         _startResendTimer();
//
//         // Show success message
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('New OTP sent to ${_phoneController.text}'),
//             backgroundColor: AppColors.primary,
//             behavior: SnackBarBehavior.floating,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(10),
//             ),
//           ),
//         );
//       } else {
//         // Show error message
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(result['message'] ?? 'Failed to resend OTP'),
//             backgroundColor: Colors.red,
//             behavior: SnackBarBehavior.floating,
//           ),
//         );
//       }
//     }
//   }
//
//   void _startResendTimer() {
//     _timer?.cancel();
//     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       if (_resendTimer > 0) {
//         setState(() {
//           _resendTimer--;
//         });
//       } else {
//         setState(() {
//           _canResend = true;
//         });
//         timer.cancel();
//       }
//     });
//   }
//
//   void _navigateBasedOnProfileCompletion() async {
//     final isProfileCompleted = await _storageService.getProfileCompletionStatus();
//
//     if (isProfileCompleted) {
//       Navigator.pushReplacementNamed(context, '/home');
//     } else {
//       Navigator.pushReplacementNamed(context, '/complete-profile');
//     }
//   }
// }
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}


