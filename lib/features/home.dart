// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
//
// import 'package:iconsax_flutter/iconsax_flutter.dart';
//
// import 'package:initiate/features/profile_screen.dart';
// import 'package:lottie/lottie.dart';
// import 'package:confetti/confetti.dart';
// import '../../core/constants/app_colors.dart';
// import '../../widgets/indian_swipe_card.dart';
// import 'connections_screen.dart';
// import 'messages_screen.dart';
//
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//
//   @override
//   _HomeScreenState createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
//   List<Profile> _profiles = [];
//   int _currentIndex = 0;
//   bool _showConnectionAnimation = false;
//   late ConfettiController _confettiController;
//   late AnimationController _connectionAnimationController;
//   bool _isLoading = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _confettiController = ConfettiController(
//       duration: const Duration(seconds: 2),
//     );
//     _connectionAnimationController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 1200),
//     );
//     _loadProfiles();
//   }
//
//   Future<void> _loadProfiles() async {
//     if (_isLoading) return;
//
//     setState(() {
//       _isLoading = true;
//     });
//
//     await Future.delayed(const Duration(seconds: 1));
//
//     setState(() {
//       _profiles = [
//         Profile(
//           id: '1',
//           name: 'Priyanka Sharma',
//           age: 26,
//           compatibility: 88,
//           zodiac: 'Libra ♎',
//           bio: 'Architect | Art Lover | Born in Kolkata',
//           images: [
//             'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=400&q=80',
//           ],
//           interests: ['Architecture', 'Art Galleries', 'Tea', 'Sketching'],
//           verified: true,
//           city: 'Kolkata',
//           education: 'IIT Kharagpur',
//         ),
//         Profile(
//           id: '2',
//           name: 'Arjun Mukherjee',
//           age: 29,
//           compatibility: 92,
//           zodiac: 'Leo ♌',
//           bio: 'Tech Entrepreneur | Fitness Enthusiast',
//           images: [
//             'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&q=80',
//           ],
//           interests: ['Startups', 'Gym', 'Investing', 'Cricket'],
//           verified: true,
//           city: 'Salt Lake City',
//           education: 'IIT Delhi',
//         ),
//         Profile(
//           id: '3',
//           name: 'Sanya Das',
//           age: 24,
//           compatibility: 76,
//           zodiac: 'Pisces ♓',
//           bio: 'Artist | Pet Lover | Creative Soul',
//           images: [
//             'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400&q=80',
//           ],
//           interests: ['Painting', 'Music', 'Animals', 'Poetry'],
//           verified: false,
//           city: 'Howrah',
//           education: 'Visva-Bharati University',
//         ),
//         Profile(
//           id: '4',
//           name: 'Rohan Chatterjee',
//           age: 31,
//           compatibility: 85,
//           zodiac: 'Taurus ♉',
//           bio: 'Master Chef | Food Explorer',
//           images: [
//             'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=400&q=80',
//           ],
//           interests: ['Cooking', 'Travel', 'Wine Tasting', 'Food Photography'],
//           verified: true,
//           city: 'New Town',
//           education: 'IHM Kolkata',
//         ),
//         Profile(
//           id: '5',
//           name: 'Tanya Banerjee',
//           age: 27,
//           compatibility: 95,
//           zodiac: 'Gemini ♊',
//           bio: 'Doctor | Classical Dancer | Meditation Guide',
//           images: [
//             'https://images.unsplash.com/photo-1488426862026-3ee34a7d66df?w=400&q=80',
//           ],
//           interests: ['Medicine', 'Dance', 'Meditation', 'Yoga'],
//           verified: true,
//           city: 'Park Street',
//           education: 'AIIMS Delhi',
//         ),
//         Profile(
//           id: '6',
//           name: 'Ishita Ghosh',
//           age: 25,
//           compatibility: 82,
//           zodiac: 'Cancer ♋',
//           bio: 'Software Engineer | Bookworm',
//           images: [
//             'https://images.unsplash.com/photo-1542596768-5d1d21f1cf98?w=400&q=80',
//           ],
//           interests: ['Coding', 'Reading', 'Coffee', 'Tech'],
//           verified: true,
//           city: 'Ballygunge',
//           education: 'Jadavpur University',
//         ),
//         Profile(
//           id: '7',
//           name: 'Ananya Sen',
//           age: 28,
//           compatibility: 90,
//           zodiac: 'Scorpio ♏',
//           bio: 'Lawyer | Social Worker | Traveller',
//           images: [
//             'https://images.unsplash.com/photo-1544725176-7c40e5a71c5e?w=400&q=80',
//           ],
//           interests: ['Law', 'Travel', 'Social Work', 'Debate'],
//           verified: true,
//           city: 'Alipore',
//           education: 'NUJS Kolkata',
//         ),
//         Profile(
//           id: '8',
//           name: 'Rohit Basu',
//           age: 30,
//           compatibility: 79,
//           zodiac: 'Sagittarius ♐',
//           bio: 'Photographer | Adventure Seeker',
//           images: [
//             'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400&q=80',
//           ],
//           interests: ['Photography', 'Travel', 'Hiking', 'Nature'],
//           verified: false,
//           city: 'Garia',
//           education: 'Rabindra Bharati University',
//         ),
//         Profile(
//           id: '9',
//           name: 'Neha Roy',
//           age: 23,
//           compatibility: 87,
//           zodiac: 'Virgo ♍',
//           bio: 'Fashion Designer | Model',
//           images: [
//             'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=400&q=80',
//           ],
//           interests: ['Fashion', 'Modeling', 'Shopping', 'Makeup'],
//           verified: true,
//           city: 'Camac Street',
//           education: 'NIFT Kolkata',
//         ),
//         Profile(
//           id: '10',
//           name: 'Siddharth Nair',
//           age: 32,
//           compatibility: 84,
//           zodiac: 'Capricorn ♑',
//           bio: 'Businessman | Car Enthusiast',
//           images: [
//             'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&q=80',
//           ],
//           interests: ['Business', 'Cars', 'Golf', 'Fine Dining'],
//           verified: true,
//           city: 'Diamond Harbour',
//           education: 'IIM Ahmedabad',
//         ),
//       ];
//       _currentIndex = 0;
//       _isLoading = false;
//     });
//   }
//
//   void _onPass() {
//     if (_currentIndex < _profiles.length) {
//       setState(() {
//         _currentIndex++;
//       });
//     }
//   }
//
//   void _onConnect() {
//     if (_currentIndex < _profiles.length) {
//       _showConnectionCelebration();
//       setState(() {
//         _currentIndex++;
//       });
//     }
//   }
//
//   void _onSave() {
//     if (_currentIndex < _profiles.length) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Row(
//             children: [
//               Icon(Iconsax.bookmark, color: AppColors.diwaliGold, size: 18),
//               const SizedBox(width: 8),
//               const Text('Profile saved!', style: TextStyle(fontSize: 14)),
//             ],
//           ),
//           backgroundColor: AppColors.surface,
//           duration: const Duration(seconds: 1),
//         ),
//       );
//       setState(() {
//         _currentIndex++;
//       });
//     }
//   }
//
//   void _showConnectionCelebration() {
//     setState(() {
//       _showConnectionAnimation = true;
//     });
//     _confettiController.play();
//     _connectionAnimationController.forward().then((_) {
//       Future.delayed(const Duration(seconds: 1), () {
//         setState(() {
//           _showConnectionAnimation = false;
//         });
//       });
//     });
//   }
//
//   void _onUndo() {
//     if (_currentIndex > 0) {
//       setState(() {
//         _currentIndex--;
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: BoxDecoration(gradient: AppColors.backgroundGradient),
//         child: Stack(
//           children: [
//             // Background Pattern
//             _buildBackgroundPattern(),
//
//             // Main Content
//             SafeArea(
//               child: Column(
//                 children: [
//                   // Modern App Bar
//                   _buildModernAppBar(),
//
//                   // Cards Stack
//                   Expanded(
//                     child: Stack(
//                       children: [
//                         // Empty State
//                         if (_profiles.isEmpty ||
//                             _currentIndex >= _profiles.length)
//                           _buildEmptyState(),
//
//                         // Swipe Cards
//                         if (_profiles.isNotEmpty &&
//                             _currentIndex < _profiles.length)
//                           _buildProfileStack(),
//
//                         // // Action Buttons
//                         // if (_profiles.isNotEmpty &&
//                         //     _currentIndex < _profiles.length)
//                         //   Positioned(
//                         //     bottom: 20,
//                         //     left: 0,
//                         //     right: 0,
//                         //     child: _buildModernActionButtons(),
//                         //   ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//
//             // Connection Animation
//             if (_showConnectionAnimation) _buildConnectionAnimation(),
//           ],
//         ),
//       ),
//       bottomNavigationBar: _buildModernBottomNav(),
//     );
//   }
//
//   Widget _buildBackgroundPattern() {
//     return Positioned.fill(
//       child: Opacity(
//         opacity: 0.05,
//         child: CustomPaint(painter: _IndianPatternPainter()),
//       ),
//     );
//   }
//
//   Widget _buildModernAppBar() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           // Logo with Indian Touch
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'Initiate',
//                 style: TextStyle(
//                   fontSize: 22,
//                   fontWeight: FontWeight.w800,
//                   color: AppColors.primary,
//                   letterSpacing: 1,
//                 ),
//               ),
//               Text(
//                 'Meaningful Connections',
//                 style: TextStyle(
//                   fontSize: 10,
//                   color: AppColors.textSecondary,
//                   letterSpacing: 2,
//                 ),
//               ),
//             ],
//           ),
//
//           // Location with Indian Flag Colors
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [AppColors.holiGreen, AppColors.holiBlue],
//               ),
//               borderRadius: BorderRadius.circular(12),
//               boxShadow: [
//                 BoxShadow(
//                   color: AppColors.primary.withOpacity(0.3),
//                   blurRadius: 8,
//                 ),
//               ],
//             ),
//             child: Row(
//               children: [
//                 Icon(Iconsax.location, size: 14, color: Colors.white),
//                 const SizedBox(width: 6),
//                 Text(
//                   'Kolkata',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 12,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           // Notifications
//           Container(
//             width: 36,
//             height: 36,
//             decoration: BoxDecoration(
//               color: AppColors.surface,
//               shape: BoxShape.circle,
//               border: Border.all(color: AppColors.primary.withOpacity(0.3)),
//             ),
//             child: Stack(
//               children: [
//                 IconButton(
//                   onPressed: () {},
//                   icon: Icon(
//                     Iconsax.notification,
//                     size: 18,
//                     color: AppColors.textPrimary,
//                   ),
//                   padding: EdgeInsets.zero,
//                 ),
//                 Positioned(
//                   top: 6,
//                   right: 6,
//                   child: Container(
//                     width: 8,
//                     height: 8,
//                     decoration: BoxDecoration(
//                       color: AppColors.holiPink,
//                       shape: BoxShape.circle,
//                       border: Border.all(color: AppColors.surface, width: 1.5),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildEmptyState() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Lottie.asset('assets/animations/empty.json', width: 150, height: 150),
//           const SizedBox(height: 16),
//           Text(
//             'No profiles nearby',
//             style: TextStyle(
//               fontSize: 16,
//               color: AppColors.textPrimary,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             'Come back later for new connections',
//             style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
//           ),
//           const SizedBox(height: 24),
//           _isLoading
//               ? CircularProgressIndicator(color: AppColors.primary)
//               : ElevatedButton(
//                   onPressed: _loadProfiles,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppColors.primary,
//                     foregroundColor: Colors.white,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 24,
//                       vertical: 10,
//                     ),
//                     elevation: 4,
//                   ),
//                   child: Text(
//                     'Discover People',
//                     style: TextStyle(fontSize: 13),
//                   ),
//                 ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildProfileStack() {
//     return Column(
//       children: [
//         // Progress Indicator
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
//           child: Row(
//             children: [
//               Expanded(
//                 child: LinearProgressIndicator(
//                   value: (_currentIndex + 1) / _profiles.length,
//                   backgroundColor: AppColors.surface,
//                   color: AppColors.primary,
//                   minHeight: 4,
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Text(
//                 '${_currentIndex + 1}/${_profiles.length}',
//                 style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
//               ),
//             ],
//           ),
//         ),
//
//         // Swipe Card
//         Expanded(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
//             child: IndianSwipeCard(
//               profile: _profiles[_currentIndex],
//               onPass: _onPass,
//               onConnect: _onConnect,
//               onSave: _onSave,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildConnectionAnimation() {
//     return Container(
//       color: Colors.black.withOpacity(0.85),
//       child: Stack(
//         children: [
//           // Confetti with Indian Colors
//           Align(
//             alignment: Alignment.topCenter,
//             child: ConfettiWidget(
//               confettiController: _confettiController,
//               blastDirection: -1.57,
//               maxBlastForce: 5,
//               minBlastForce: 2,
//               emissionFrequency: 0.05,
//               numberOfParticles: 30,
//               gravity: 0.1,
//               colors: const [
//                 AppColors.primary,
//                 AppColors.holiPink,
//                 AppColors.holiGreen,
//                 AppColors.diwaliGold,
//               ],
//             ),
//           ),
//
//           Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Lottie.asset(
//                   'assets/animations/match.json',
//                   width: 200,
//                   height: 200,
//                   controller: _connectionAnimationController,
//                 ),
//                 Text(
//                   'CONNECTION MADE!',
//                   style: TextStyle(
//                     fontSize: 24,
//                     fontWeight: FontWeight.w800,
//                     color: AppColors.primary,
//                     letterSpacing: 2,
//                   ),
//                 ).animate().fadeIn(delay: 300.ms).scale(delay: 300.ms),
//                 const SizedBox(height: 12),
//                 Text(
//                   'You connected with ${_profiles[_currentIndex - 1].name}',
//                   style: TextStyle(
//                     fontSize: 14,
//                     color: AppColors.textSecondary,
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 24),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     ElevatedButton(
//                       onPressed: () {
//                         setState(() {
//                           _showConnectionAnimation = false;
//                         });
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.transparent,
//                         foregroundColor: Colors.white,
//                         side: const BorderSide(color: Colors.white),
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 20,
//                           vertical: 10,
//                         ),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                       ),
//                       child: const Text('Continue'),
//                     ),
//                     const SizedBox(width: 12),
//                     ElevatedButton(
//                       onPressed: () {
//                         setState(() {
//                           _showConnectionAnimation = false;
//                         });
//                         _openChat(_profiles[_currentIndex - 1]);
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: AppColors.primary,
//                         foregroundColor: Colors.white,
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 20,
//                           vertical: 10,
//                         ),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                       ),
//                       child: const Text('Chat Now'),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildModernBottomNav() {
//     return Container(
//       decoration: BoxDecoration(
//         color: AppColors.surface,
//         border: Border(top: BorderSide(color: AppColors.secondary, width: 1)),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.2),
//             blurRadius: 10,
//             offset: const Offset(0, -2),
//           ),
//         ],
//       ),
//       child: SafeArea(
//         top: false,
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 8),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: [
//               _buildNavItem(
//                 icon: Iconsax.home,
//                 label: 'Discover',
//                 isActive: true,
//                 onTap: () {
//                   // Navigator.push(context, MaterialPageRoute(builder: (context)=>DiscoverScreen()));
//                 },
//               ),
//               _buildNavItem(
//                 icon: Iconsax.heart,
//                 label: 'Likes',
//                 badgeCount: 5,
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => ConnectionsScreen(),
//                     ),
//                   );
//                 },
//               ),
//               _buildNavItem(
//                 icon: Iconsax.message,
//                 label: 'Messages',
//                 badgeCount: 3,
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => MessagesScreen()),
//                   );
//                 },
//               ),
//               _buildNavItem(
//                 icon: Iconsax.user,
//                 label: 'Profile',
//
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => ProfileScreen()),
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildNavItem({
//     required IconData icon,
//     required String label,
//     bool isActive = false,
//     int? badgeCount,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Stack(
//             children: [
//               Container(
//                 width: 36,
//                 height: 36,
//                 decoration: BoxDecoration(
//                   color: isActive
//                       ? AppColors.primary.withOpacity(0.15)
//                       : Colors.transparent,
//                   shape: BoxShape.circle,
//                 ),
//                 child: Icon(
//                   icon,
//                   color: isActive ? AppColors.primary : AppColors.textSecondary,
//                   size: 18,
//                 ),
//               ),
//               if (badgeCount != null)
//                 Positioned(
//                   top: 0,
//                   right: 0,
//                   child: Container(
//                     width: 14,
//                     height: 14,
//                     decoration: BoxDecoration(
//                       color: AppColors.holiPink,
//                       shape: BoxShape.circle,
//                       border: Border.all(color: AppColors.surface, width: 1.5),
//                     ),
//                     child: Center(
//                       child: Text(
//                         badgeCount.toString(),
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 8,
//                           fontWeight: FontWeight.w800,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//             ],
//           ),
//           const SizedBox(height: 4),
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 10,
//               color: isActive ? AppColors.primary : AppColors.textSecondary,
//               fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void _openChat(Profile profile) {
//     // Navigate to chat screen
//   }
//
//   @override
//   void dispose() {
//     _confettiController.dispose();
//     _connectionAnimationController.dispose();
//     super.dispose();
//   }
// }
//
// class Profile {
//   final String id;
//   final String name;
//   final int age;
//   final int compatibility;
//   final String zodiac;
//   final String bio;
//   final List<String> images;
//   final List<String> interests;
//   final bool verified;
//   final String city;
//   final String education;
//   final double? distance;
//   final bool? isOnline;
//
//   Profile({
//     required this.id,
//     required this.name,
//     required this.age,
//     required this.compatibility,
//     required this.zodiac,
//     required this.bio,
//     required this.images,
//     required this.interests,
//     required this.verified,
//     required this.city,
//     required this.education,
//     this.distance,
//     this.isOnline,
//   });
// }
//
// class _IndianPatternPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = AppColors.primary.withOpacity(0.3)
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 1;
//
//     // Draw Indian inspired patterns (Mendhi style)
//     for (double i = 0; i < size.width; i += 40) {
//       for (double j = 0; j < size.height; j += 40) {
//         final path = Path()
//           ..moveTo(i, j)
//           ..cubicTo(i + 10, j - 5, i + 20, j + 5, i + 30, j)
//           ..cubicTo(i + 35, j + 10, i + 25, j + 15, i + 20, j + 10)
//           ..cubicTo(i + 15, j + 15, i + 5, j + 10, i, j + 20);
//         canvas.drawPath(path, paint);
//       }
//     }
//   }
//
//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// }
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:cached_network_image/cached_network_image.dart'; // Add this import
import 'package:initiate/features/profile_screen.dart';
import 'package:lottie/lottie.dart';
import 'package:confetti/confetti.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/indian_swipe_card.dart';
import 'boost/BoostScreen.dart';
import 'connections_screen.dart';
import 'messages_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  List<Profile> _profiles = [];
  List<Profile> _displayedProfiles = [];
  int _currentIndex = 0;
  bool _showConnectionAnimation = false;
  late ConfettiController _confettiController;
  late AnimationController _connectionAnimationController;
  bool _isLoading = false;
  bool _isLoadingMore = false;
  int _selectedHomeTab = 0; // 0: For You, 1: Boost
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(
      duration: const Duration(seconds: 2),
    );
    _connectionAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _scrollController.addListener(_scrollListener);
    _loadInitialProfiles();
  }

  Future<void> _loadInitialProfiles() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _profiles = [
        Profile(
          id: '1',
          name: 'Priyanka Sharma',
          age: 26,
          compatibility: 88,
          zodiac: 'Libra ♎',
          bio: 'Architect | Art Lover | Born in Kolkata',
          images: [
            'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=400&q=80',
          ],
          interests: ['Architecture', 'Art Galleries', 'Tea', 'Sketching'],
          verified: true,
          city: 'Kolkata',
          education: 'IIT Kharagpur',
        ),
        Profile(
          id: '2',
          name: 'Arjun Mukherjee',
          age: 29,
          compatibility: 92,
          zodiac: 'Leo ♌',
          bio: 'Tech Entrepreneur | Fitness Enthusiast',
          images: [
            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&q=80',
          ],
          interests: ['Startups', 'Gym', 'Investing', 'Cricket'],
          verified: true,
          city: 'Salt Lake City',
          education: 'IIT Delhi',
        ),
        Profile(
          id: '3',
          name: 'Sanya Das',
          age: 24,
          compatibility: 76,
          zodiac: 'Pisces ♓',
          bio: 'Artist | Pet Lover | Creative Soul',
          images: [
            'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400&q=80',
          ],
          interests: ['Painting', 'Music', 'Animals', 'Poetry'],
          verified: false,
          city: 'Howrah',
          education: 'Visva-Bharati University',
        ),
        Profile(
          id: '4',
          name: 'Rohan Chatterjee',
          age: 31,
          compatibility: 85,
          zodiac: 'Taurus ♉',
          bio: 'Master Chef | Food Explorer',
          images: [
            'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=400&q=80',
          ],
          interests: ['Cooking', 'Travel', 'Wine Tasting', 'Food Photography'],
          verified: true,
          city: 'New Town',
          education: 'IHM Kolkata',
        ),
        Profile(
          id: '5',
          name: 'Tanya Banerjee',
          age: 27,
          compatibility: 95,
          zodiac: 'Gemini ♊',
          bio: 'Doctor | Classical Dancer | Meditation Guide',
          images: [
            'https://images.unsplash.com/photo-1488426862026-3ee34a7d66df?w=400&q=80',
          ],
          interests: ['Medicine', 'Dance', 'Meditation', 'Yoga'],
          verified: true,
          city: 'Park Street',
          education: 'AIIMS Delhi',
        ),
        Profile(
          id: '6',
          name: 'Ishita Ghosh',
          age: 25,
          compatibility: 82,
          zodiac: 'Cancer ♋',
          bio: 'Software Engineer | Bookworm',
          images: [
            'https://images.unsplash.com/photo-1542596768-5d1d21f1cf98?w=400&q=80',
          ],
          interests: ['Coding', 'Reading', 'Coffee', 'Tech'],
          verified: true,
          city: 'Ballygunge',
          education: 'Jadavpur University',
        ),
        Profile(
          id: '7',
          name: 'Ananya Sen',
          age: 28,
          compatibility: 90,
          zodiac: 'Scorpio ♏',
          bio: 'Lawyer | Social Worker | Traveller',
          images: [
            'https://images.unsplash.com/photo-1544725176-7c40e5a71c5e?w=400&q=80',
          ],
          interests: ['Law', 'Travel', 'Social Work', 'Debate'],
          verified: true,
          city: 'Alipore',
          education: 'NUJS Kolkata',
        ),
        Profile(
          id: '8',
          name: 'Rohit Basu',
          age: 30,
          compatibility: 79,
          zodiac: 'Sagittarius ♐',
          bio: 'Photographer | Adventure Seeker',
          images: [
            'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400&q=80',
          ],
          interests: ['Photography', 'Travel', 'Hiking', 'Nature'],
          verified: false,
          city: 'Garia',
          education: 'Rabindra Bharati University',
        ),
      ];
      _displayedProfiles = _profiles.take(4).toList(); // Show first 4 profiles
      _currentIndex = 0;
      _isLoading = false;
    });
  }

  Future<void> _loadMoreProfiles() async {
    if (_isLoadingMore || _displayedProfiles.length >= _profiles.length) {
      return;
    }

    setState(() {
      _isLoadingMore = true;
    });

    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      final startIndex = _displayedProfiles.length;
      final endIndex = startIndex + 4;
      if (startIndex < _profiles.length) {
        _displayedProfiles.addAll(
          _profiles.sublist(
            startIndex,
            endIndex < _profiles.length ? endIndex : _profiles.length,
          ),
        );
      }
      _isLoadingMore = false;
    });
  }

  void _scrollListener() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      _loadMoreProfiles();
    }
  }

  void _onPass() {
    if (_currentIndex < _displayedProfiles.length - 1) {
      setState(() {
        _currentIndex++;
      });
    } else if (_displayedProfiles.length < _profiles.length) {
      _loadMoreProfiles().then((_) {
        setState(() {
          _currentIndex++;
        });
      });
    } else {
      setState(() {
        _currentIndex++;
      });
    }
  }

  void _onConnect() {
    if (_currentIndex < _displayedProfiles.length - 1) {
      _showConnectionCelebration();
      setState(() {
        _currentIndex++;
      });
    } else if (_displayedProfiles.length < _profiles.length) {
      _loadMoreProfiles().then((_) {
        _showConnectionCelebration();
        setState(() {
          _currentIndex++;
        });
      });
    } else {
      _showConnectionCelebration();
      setState(() {
        _currentIndex++;
      });
    }
  }

  void _onSave() {
    if (_currentIndex < _displayedProfiles.length - 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Iconsax.bookmark, color: AppColors.diwaliGold, size: 18),
              const SizedBox(width: 8),
              const Text('Profile saved!', style: TextStyle(fontSize: 14)),
            ],
          ),
          backgroundColor: AppColors.surface,
          duration: const Duration(seconds: 1),
        ),
      );
      setState(() {
        _currentIndex++;
      });
    } else if (_displayedProfiles.length < _profiles.length) {
      _loadMoreProfiles().then((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Iconsax.bookmark, color: AppColors.diwaliGold, size: 18),
                const SizedBox(width: 8),
                const Text('Profile saved!', style: TextStyle(fontSize: 14)),
              ],
            ),
            backgroundColor: AppColors.surface,
            duration: const Duration(seconds: 1),
          ),
        );
        setState(() {
          _currentIndex++;
        });
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Iconsax.bookmark, color: AppColors.diwaliGold, size: 18),
              const SizedBox(width: 8),
              const Text('Profile saved!', style: TextStyle(fontSize: 14)),
            ],
          ),
          backgroundColor: AppColors.surface,
          duration: const Duration(seconds: 1),
        ),
      );
      setState(() {
        _currentIndex++;
      });
    }
  }

  void _showConnectionCelebration() {
    setState(() {
      _showConnectionAnimation = true;
    });
    _confettiController.play();
    _connectionAnimationController.forward().then((_) {
      Future.delayed(const Duration(seconds: 1), () {
        setState(() {
          _showConnectionAnimation = false;
        });
      });
    });
  }

  void _onUndo() {
    if (_currentIndex > 0) {
      setState(() {
        _currentIndex--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFAFAFA),
              Color(0xFFF5F5F5),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Main Content
            SafeArea(
              child: Column(
                children: [
                  // Modern App Bar
                  _buildModernAppBar(),

                  // For You & Boost Tabs
                  _buildHomeTabs(),

                  // Cards Stack or Boost Content
                  Expanded(
                    child: _selectedHomeTab == 0
                        ? _buildForYouContent()
                        : _buildBoostContent(),
                  ),
                ],
              ),
            ),

            // Connection Animation
            if (_showConnectionAnimation) _buildConnectionAnimation(),
          ],
        ),
      ),
      bottomNavigationBar: _buildModernBottomNav(),
    );
  }

  Widget _buildModernAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFFF6B9D),
                      Color(0xFFFE3C72),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Center(
                  child: Icon(
                    Icons.flash_on,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Initiate',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: Colors.black,
                      letterSpacing: -0.5,
                    ),
                  ),
                  Text(
                    'For You',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ],
          ),

          // Right Icons
          Row(
            children: [
              // Boost Icon
              GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedHomeTab = 1;
                  });
                },
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _selectedHomeTab == 1
                          ? const Color(0xFFFE3C72)
                          : Colors.grey[300]!,
                    ),
                    color: _selectedHomeTab == 1
                        ? const Color(0xFFFFE7EA)
                        : Colors.transparent,
                  ),
                  child: Icon(
                    Icons.flash_on,
                    color: _selectedHomeTab == 1
                        ? const Color(0xFFFE3C72)
                        : Colors.grey[600],
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Notifications
              Stack(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: const Icon(
                      Iconsax.notification,
                      size: 20,
                      color: Colors.grey,
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFE3C72),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHomeTabs() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: _buildHomeTabButton('For You', 0),
          ),
          Expanded(
            child: _buildHomeTabButton('Boost', 1),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeTabButton(String text, int index) {
    final isSelected = _selectedHomeTab == index;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedHomeTab = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isSelected ? const Color(0xFFFE3C72) : Colors.transparent,
                width: 3,
              ),
            ),
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? const Color(0xFFFE3C72) : Colors.grey[600],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildForYouContent() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          color: Color(0xFFFE3C72),
        ),
      );
    }

    if (_displayedProfiles.isEmpty || _currentIndex >= _displayedProfiles.length) {
      return _buildEmptyState();
    }

    final currentProfile = _displayedProfiles[_currentIndex];

    // Preload next images
    if (_currentIndex + 1 < _displayedProfiles.length) {
      final nextProfile = _displayedProfiles[_currentIndex + 1];
      for (final imageUrl in nextProfile.images) {
        precacheImage(NetworkImage(imageUrl), context);
      }
    }

    return Stack(
      children: [
        // Current Profile Card
        Column(
          children: [
            // Progress Indicator
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: LinearProgressIndicator(
                      value: (_currentIndex + 1) / _displayedProfiles.length,
                      backgroundColor: Colors.grey[200],
                      color: const Color(0xFFFE3C72),
                      minHeight: 4,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${_currentIndex + 1}/${_displayedProfiles.length}',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),

            // Swipe Card
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                child: IndianSwipeCard(
                  profile: currentProfile,
                  onPass: _onPass,
                  onConnect: _onConnect,
                  onSave: _onSave,
                ),
              ),
            ),
          ],
        ),

        // Loading indicator for more profiles
        if (_isLoadingMore && _currentIndex >= _displayedProfiles.length - 2)
          Positioned(
            bottom: 100,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: const CircularProgressIndicator(
                  color: Color(0xFFFE3C72),
                ),
              ),
            ),
          ),

        // Boost Promo Banner
        Positioned(
          bottom: 20,
          left: 16,
          right: 16,
          child: _buildBoostPromoBanner(),
        ),
      ],
    );
  }

  Widget _buildBoostPromoBanner() {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const BoostScreen()),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFFFF6B9D),
              Color(0xFFFE3C72),
            ],
            begin: Alignment.centerLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.flash_on,
                color: Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Get 10x More Views',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Boost your profile to be seen first',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'BOOST',
                style: TextStyle(
                  color: Color(0xFFFE3C72),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBoostContent() {
    return SingleChildScrollView(
      controller: _scrollController,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Boost Header
            const Text(
              'Get Noticed Faster',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Boost your profile to appear at the top of search results',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 24),

            // Boost Options Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.9,
              children: [
                _buildBoostOptionCard(
                  icon: Icons.flash_on,
                  title: 'Standard Boost',
                  subtitle: '30 min visibility',
                  price: '₹175',
                  gradientColors: [
                    const Color(0xFFFFE7EA),
                    const Color(0xFFFFF0F2),
                  ],
                ),
                _buildBoostOptionCard(
                  icon: Icons.timelapse,
                  title: 'Primetime Boost',
                  subtitle: 'Peak hours only',
                  price: '₹1,160',
                  gradientColors: [
                    const Color(0xFFE7F5FF),
                    const Color(0xFFF0F9FF),
                  ],
                ),
                _buildBoostOptionCard(
                  icon: Icons.star,
                  title: 'Super Boost',
                  subtitle: '12 hours visibility',
                  price: '₹11,100',
                  gradientColors: [
                    const Color(0xFFFFF7E6),
                    const Color(0xFFFFFBF0),
                  ],
                ),
                _buildBoostOptionCard(
                  icon: Icons.workspace_premium,
                  title: 'Gold Boost',
                  subtitle: 'Monthly subscription',
                  price: 'Free Boost',
                  gradientColors: [
                    const Color(0xFFF2E7FF),
                    const Color(0xFFF9F0FF),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 24),

            // How Boost Works
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'How Boost Works',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildFeatureItem(
                    icon: Icons.visibility,
                    title: 'Get Seen First',
                    subtitle: 'Appear at the top of nearby profiles',
                  ),
                  _buildFeatureItem(
                    icon: Icons.trending_up,
                    title: '10x More Views',
                    subtitle: 'Increase your visibility significantly',
                  ),
                  _buildFeatureItem(
                    icon: Icons.favorite,
                    title: 'More Likes',
                    subtitle: 'Receive more likes during boost period',
                  ),
                  _buildFeatureItem(
                    icon: Icons.message,
                    title: 'More Messages',
                    subtitle: 'Get more conversations started',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Loading indicator for more content
            if (_isLoadingMore)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: CircularProgressIndicator(
                    color: Color(0xFFFE3C72),
                  ),
                ),
              ),

            // CTA Button
            Container(
              width: double.infinity,
              height: 56,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFFF6B9D),
                    Color(0xFFFE3C72),
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFE3C72).withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(30),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BoostScreen(),
                      ),
                    );
                  },
                  child: const Center(
                    child: Text(
                      'VIEW ALL BOOST PLANS',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildBoostOptionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String price,
    required List<Color> gradientColors,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const BoostScreen()),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(
                    icon,
                    color: const Color(0xFFFE3C72),
                    size: 24,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFFE3C72),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureItem({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFFFE7EA),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: const Color(0xFFFE3C72),
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              'assets/animations/empty.json',
              width: 150,
              height: 150,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 16),
            const Text(
              'No more profiles nearby',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black87,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Check back later for new connections',
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _loadInitialProfiles,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFE3C72),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
              child: const Text(
                'Refresh Profiles',
                style: TextStyle(fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConnectionAnimation() {
    return Container(
      color: Colors.black.withOpacity(0.85),
      child: Stack(
        children: [
          // Confetti
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirection: -1.57,
              maxBlastForce: 5,
              minBlastForce: 2,
              emissionFrequency: 0.05,
              numberOfParticles: 30,
              gravity: 0.1,
              colors: const [
                Color(0xFFFE3C72),
                Color(0xFFFF6B9D),
                Colors.white,
                Colors.yellow,
              ],
            ),
          ),

          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Lottie.asset(
                  'assets/animations/match.json',
                  width: 200,
                  height: 200,
                  controller: _connectionAnimationController,
                ),
                const Text(
                  'CONNECTION MADE!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: 2,
                  ),
                ).animate().fadeIn(delay: 300.ms).scale(delay: 300.ms),
                const SizedBox(height: 12),
                Text(
                  'You connected with ${_displayedProfiles[_currentIndex - 1].name}',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _showConnectionAnimation = false;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text('Continue'),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _showConnectionAnimation = false;
                        });
                        _openChat(_displayedProfiles[_currentIndex - 1]);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFE3C72),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text('Chat Now'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey[300]!)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                icon: Iconsax.home,
                label: 'For You',
                isActive: _selectedHomeTab == 0,
                onTap: () {
                  setState(() {
                    _selectedHomeTab = 0;
                  });
                },
              ),
              _buildNavItem(
                icon: Iconsax.heart,
                label: 'Likes',
                badgeCount: 5,
                isActive: false,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ConnectionsScreen(),
                    ),
                  );
                },
              ),
              _buildNavItem(
                icon: Icons.flash_on,
                label: 'Boost',
                isActive: _selectedHomeTab == 1,
                onTap: () {
                  setState(() {
                    _selectedHomeTab = 1;
                  });
                },
              ),
              _buildNavItem(
                icon: Iconsax.message,
                label: 'Messages',
                badgeCount: 3,
                isActive: false,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const MessagesScreen()),
                  );
                },
              ),
              _buildNavItem(
                icon: Iconsax.user,
                label: 'Profile',
                isActive: false,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ProfileScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    bool isActive = false,
    int? badgeCount,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: isActive
                      ? const Color(0xFFFE3C72).withOpacity(0.15)
                      : Colors.transparent,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: isActive ? const Color(0xFFFE3C72) : Colors.grey[600],
                  size: 18,
                ),
              ),
              if (badgeCount != null)
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: const BoxDecoration(
                      color: Color(0xFFFE3C72),
                      shape: BoxShape.circle,
                      border: Border.fromBorderSide(BorderSide(color: Colors.white, width: 1.5)),
                    ),
                    child: Center(
                      child: Text(
                        badgeCount.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 8,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: isActive ? const Color(0xFFFE3C72) : Colors.grey[600],
              fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  void _openChat(Profile profile) {
    // Navigate to chat screen
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _connectionAnimationController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}

class Profile {
  final String id;
  final String name;
  final int age;
  final int compatibility;
  final String zodiac;
  final String bio;
  final List<String> images;
  final List<String> interests;
  final bool verified;
  final String city;
  final String education;
  final double? distance;
  final bool? isOnline;

  Profile({
    required this.id,
    required this.name,
    required this.age,
    required this.compatibility,
    required this.zodiac,
    required this.bio,
    required this.images,
    required this.interests,
    required this.verified,
    required this.city,
    required this.education,
    this.distance,
    this.isOnline,
  });
}