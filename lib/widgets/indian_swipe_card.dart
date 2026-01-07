import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import '../core/constants/app_colors.dart';
import '../features/home.dart';

class IndianSwipeCard extends StatefulWidget {
  final Profile profile;
  final VoidCallback onPass;
  final VoidCallback onConnect;
  final VoidCallback onSave;

  const IndianSwipeCard({
    super.key,
    required this.profile,
    required this.onPass,
    required this.onConnect,
    required this.onSave,
  });

  @override
  _IndianSwipeCardState createState() => _IndianSwipeCardState();
}

class _IndianSwipeCardState extends State<IndianSwipeCard> {
  double _offsetX = 0;
  double _angle = 0;
  bool _isDragging = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragStart: (_) => setState(() => _isDragging = true),
      onHorizontalDragUpdate: (details) {
        setState(() {
          _offsetX += details.delta.dx;
          _angle = (_offsetX / MediaQuery.of(context).size.width) * 0.2;
        });
      },
      onHorizontalDragEnd: (details) {
        final screenWidth = MediaQuery.of(context).size.width;
        final threshold = screenWidth * 0.3;

        if (_offsetX.abs() > threshold) {
          if (_offsetX < 0) {
            _swipeLeft();
          } else {
            _swipeRight();
          }
        } else {
          _resetCard();
        }
        setState(() => _isDragging = false);
      },
      child: Transform.translate(
        offset: Offset(_offsetX, 0),
        child: Transform.rotate(
          angle: _angle,
          child: _buildCard(),
        ),
      ),
    );
  }

  Widget _buildCard() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: AppColors.cardGradient,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            // Profile Image
            Positioned.fill(
              child: CachedNetworkImage(
                imageUrl: widget.profile.images[0],
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: AppColors.surface,
                  child: Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  ),
                ),
              ),
            ),

            // Gradient Overlay
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.4),
                    Colors.black.withOpacity(0.8),
                  ],
                ),
              ),
            ),

            // Content
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Row - Name, Age, Compatibility
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${widget.profile.name}, ${widget.profile.age}',
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            widget.profile.zodiac,
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),

                      // Compatibility Badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              AppColors.primary,
                              AppColors.secondary,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(Iconsax.heart, size: 14, color: Colors.white),
                            const SizedBox(width: 4),
                            Text(
                              '${widget.profile.compatibility}%',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  // Bio
                  Text(
                    widget.profile.bio,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 12),

                  // Education
                  Row(
                    children: [
                      Icon(Iconsax.building, size: 14, color: AppColors.textPrimary),
                      const SizedBox(width: 6),
                      Text(
                        widget.profile.education,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Location
                  Row(
                    children: [
                      Icon(Iconsax.location, size: 14, color: Colors.teal),
                      const SizedBox(width: 6),
                      Text(
                        widget.profile.city,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // Interests
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: widget.profile.interests.map((interest) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.3),
                          ),
                        ),
                        child: Text(
                          interest,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.white,
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  // Verified Badge
                  if (widget.profile.verified)
                    Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.success.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppColors.success),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Iconsax.verify, size: 12, color: AppColors.success),
                            const SizedBox(width: 4),
                            Text(
                              'Verified',
                              style: TextStyle(
                                fontSize: 10,
                                color: AppColors.success,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Swipe Indicators
            if (_isDragging)
              Positioned(
                left: _offsetX < 0 ? 20 : null,
                right: _offsetX > 0 ? 20 : null,
                top: MediaQuery.of(context).size.height * 0.3,
                child: Transform.rotate(
                  angle: -0.3,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: _offsetX < 0
                          ? AppColors.error.withOpacity(0.2)
                          : AppColors.primary.withOpacity(0.2),
                      border: Border.all(
                        color: _offsetX < 0 ? AppColors.error : AppColors.primary,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          _offsetX < 0 ? Iconsax.close_circle : Iconsax.heart,
                          color: _offsetX < 0 ? AppColors.error : AppColors.primary,
                          size: 18,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _offsetX < 0 ? 'PASS' : 'CONNECT',
                          style: TextStyle(
                            fontSize: 14,
                            color: _offsetX < 0 ? AppColors.error : AppColors.primary,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _swipeLeft() {
    _animateOffScreen(-MediaQuery.of(context).size.width * 1.5).then((_) {
      widget.onPass();
      _resetCard();
    });
  }

  void _swipeRight() {
    _animateOffScreen(MediaQuery.of(context).size.width * 1.5).then((_) {
      widget.onConnect();
      _resetCard();
    });
  }

  Future<void> _animateOffScreen(double targetX) async {
    final animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: Navigator.of(context),
    );

    final animation = Tween<double>(begin: _offsetX, end: targetX).animate(
      CurvedAnimation(parent: animationController, curve: Curves.easeOut),
    );

    animation.addListener(() {
      setState(() {
        _offsetX = animation.value;
        _angle = (animation.value / MediaQuery.of(context).size.width) * 0.3;
      });
    });

    await animationController.forward();
    animationController.dispose();
  }

  void _resetCard() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) {
        setState(() {
          _offsetX = 0;
          _angle = 0;
        });
      }
    });
  }
}