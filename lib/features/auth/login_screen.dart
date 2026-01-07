// import 'package:flutter/material.dart';
// import 'package:iconsax_flutter/iconsax_flutter.dart';
// import '../../core/constants/app_colors.dart';
// import '../../core/constants/app_images.dart';
// import '../../widgets/custom_button.dart';
//
// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});
//
//   @override
//   _LoginScreenState createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   bool _obscurePassword = true;
//   bool _rememberMe = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: Container(
//           decoration: const BoxDecoration(
//             gradient: AppColors.backgroundGradient,
//           ),
//           child: SafeArea(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Back Button
//                   // IconButton(
//                   //   onPressed: () => Navigator.pop(context),
//                   //   icon: const Icon(Iconsax.arrow_left_2),
//                   //   color: AppColors.textPrimary,
//                   // ),
//                   //
//                   const SizedBox(height: 20),
//
//                   // Welcome Text
//                   Text(
//                     'Welcome Back!',
//                     style: Theme.of(context).textTheme.displayLarge?.copyWith(
//                       fontSize: 35,
//                       fontWeight: FontWeight.w800,
//                       color: AppColors.textPrimary,
//                     ),
//                   ),
//
//                   const SizedBox(height: 10),
//
//                   Text(
//                     'Sign in to continue your dating journey',
//                     style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                       color: AppColors.textSecondary,
//                       fontSize: 14,
//                     ),
//                   ),
//
//                   const SizedBox(height: 40),
//
//                   // Login Form
//                   Form(
//                     key: _formKey,
//                     child: Column(
//                       children: [
//                         // Email Field
//                         _buildTextField(
//                           controller: _emailController,
//                           label: 'Email Address',
//                           hintText: 'Enter your email',
//                           prefixIcon: Iconsax.sms,
//                           keyboardType: TextInputType.emailAddress,
//                           validator: (value) {
//                             if (value == null || value.isEmpty) {
//                               return 'Please enter your email';
//                             }
//                             if (!value.contains('@')) {
//                               return 'Please enter a valid email';
//                             }
//                             return null;
//                           },
//                         ),
//
//                         const SizedBox(height: 20),
//
//                         // Password Field
//                         _buildTextField(
//                           controller: _passwordController,
//                           label: 'Password',
//                           hintText: 'Enter your password',
//                           prefixIcon: Iconsax.lock,
//                           suffixIcon: IconButton(
//                             onPressed: () {
//                               setState(() {
//                                 _obscurePassword = !_obscurePassword;
//                               });
//                             },
//                             icon: Icon(
//                               _obscurePassword
//                                   ? Iconsax.eye_slash
//                                   : Iconsax.eye,
//                               color: AppColors.textSecondary,
//                             ),
//                           ),
//                           obscureText: _obscurePassword,
//                           validator: (value) {
//                             if (value == null || value.isEmpty) {
//                               return 'Please enter your password';
//                             }
//                             if (value.length < 6) {
//                               return 'Password must be at least 6 characters';
//                             }
//                             return null;
//                           },
//                         ),
//
//                         const SizedBox(height: 20),
//
//                         // Remember Me & Forgot Password
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             // Remember Me
//                             Row(
//                               children: [
//                                 Checkbox(
//                                   value: _rememberMe,
//                                   onChanged: (value) {
//                                     setState(() {
//                                       _rememberMe = value ?? false;
//                                     });
//                                   },
//                                   activeColor: AppColors.primary,
//                                   checkColor: Colors.white,
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(6),
//                                   ),
//                                 ),
//                                 Text(
//                                   'Remember me',
//                                   style: TextStyle(
//                                     color: AppColors.textSecondary,
//                                   ),
//                                 ),
//                               ],
//                             ),
//
//                             // Forgot Password
//                             TextButton(
//                               onPressed: () {
//                                 // Navigate to forgot password screen
//                               },
//                               child: Text(
//                                 'Forgot Password?',
//                                 style: TextStyle(
//                                   color: AppColors.primary,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//
//                         const SizedBox(height: 30),
//
//                         // Sign In Button
//                         CustomButton(
//                           onPressed: _signIn,
//                           text: 'Sign In',
//                           suffixIcon: Iconsax.arrow_right_3,
//                         ),
//
//                         const SizedBox(height: 30),
//
//                         // Divider
//                         Row(
//                           children: [
//                             Expanded(
//                               child: Divider(
//                                 color: AppColors.textDisabled,
//                               ),
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.symmetric(horizontal: 16),
//                               child: Text(
//                                 'Or continue with',
//                                 style: TextStyle(
//                                   color: AppColors.textSecondary,
//                                 ),
//                               ),
//                             ),
//                             Expanded(
//                               child: Divider(
//                                 color: AppColors.textDisabled,
//                               ),
//                             ),
//                           ],
//                         ),
//
//                         const SizedBox(height: 30),
//
//                         // Social Login Buttons
//                         Row(
//                           children: [
//                             Expanded(
//                               child: _buildSocialButton(
//                                 icon: AppImages.googleLogo,
//                                 text: 'Google',
//                                 onPressed: () => _signInWithGoogle(),
//                               ),
//                             ),
//
//                             const SizedBox(width: 16),
//
//                             Expanded(
//                               child: _buildSocialButton(
//                                 icon: AppImages.appleLogo,
//                                 text: 'Apple',
//                                 onPressed: () => _signInWithApple(),
//                                 isDark: true,
//                               ),
//                             ),
//
//                             const SizedBox(width: 16),
//
//
//                           ],
//                         ),
//
//                         const SizedBox(height: 20),
//
//                         // Sign Up Link
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text(
//                               "Don't have an account? ",
//                               style: TextStyle(
//                                 color: AppColors.textSecondary,
//                               ),
//                             ),
//                             TextButton(
//                               onPressed: () {
//                                 Navigator.pushNamed(context, '/signup');
//                               },
//                               child: Text(
//                                 'Sign Up',
//                                 style: TextStyle(
//                                   color: AppColors.primary,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String label,
//     required String hintText,
//     required IconData prefixIcon,
//     Widget? suffixIcon,
//     TextInputType? keyboardType,
//     bool obscureText = false,
//     String? Function(String?)? validator,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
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
//           controller: controller,
//           obscureText: obscureText,
//           keyboardType: keyboardType,
//           validator: validator,
//           style: TextStyle(
//             color: AppColors.textPrimary,
//           ),
//           decoration: InputDecoration(
//             hintText: hintText,
//             hintStyle: TextStyle(
//               color: AppColors.textDisabled,
//             ),
//             prefixIcon: Icon(
//               prefixIcon,
//               color: AppColors.textSecondary,
//             ),
//             suffixIcon: suffixIcon,
//             filled: true,
//             fillColor: AppColors.surface,
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(16),
//               borderSide: BorderSide.none,
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(16),
//               borderSide: BorderSide(
//                 color: AppColors.primary,
//                 width: 2,
//               ),
//             ),
//             contentPadding: const EdgeInsets.symmetric(
//               horizontal: 20,
//               vertical: 18,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildSocialButton({
//     required String icon,
//     required String text,
//     required VoidCallback onPressed,
//     bool isDark = false,
//   }) {
//     return OutlinedButton(
//       onPressed: onPressed,
//       style: OutlinedButton.styleFrom(
//         backgroundColor: isDark ? Colors.black : AppColors.surface,
//         foregroundColor: AppColors.textPrimary,
//         padding: const EdgeInsets.symmetric(vertical: 16),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(16),
//         ),
//         side: BorderSide(
//           color: AppColors.surfaceLight,
//         ),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Image.asset(
//               icon,
//               width: 15,
//               height: 15,
//               color: isDark ? Colors.white : null,
//             ),
//           ),
//           const SizedBox(width: 10),
//           Text(
//             text,
//             style: TextStyle(
//               fontWeight: FontWeight.w600,
//               color: isDark ? Colors.white : AppColors.textPrimary,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void _signIn() {
//     if (_formKey.currentState!.validate()) {
//       // Implement sign in logic
//       Navigator.pushReplacementNamed(context, '/home');
//     }
//   }
//
//   void _signInWithGoogle() {
//     // Implement Google sign in
//   }
//
//   void _signInWithApple() {
//     // Implement Apple sign in
//   }
//
//   void _signInWithFacebook() {
//     // Implement Facebook sign in
//   }
// }
//
