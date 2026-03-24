import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// Premium custom star rating widget
/// Supports interactive and display-only modes with animations
class RatingStars extends StatelessWidget {
  final double rating;
  final double size;
  final Color activeColor;
  final Color inactiveColor;
  final bool showValue;
  final TextStyle? valueStyle;
  final MainAxisAlignment alignment;
  final VoidCallback? onTap;

  const RatingStars({
    super.key,
    required this.rating,
    this.size = 16,
    this.activeColor = AppColors.ratingStar,
    this.inactiveColor = AppColors.ratingStarEmpty,
    this.showValue = true,
    this.valueStyle,
    this.alignment = MainAxisAlignment.start,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final starWidget = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: alignment,
      children: _buildStars(),
    );

    if (showValue) {
      return GestureDetector(
        onTap: onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            starWidget,
            const SizedBox(width: 4),
            Text(
              rating.toStringAsFixed(1),
              style: valueStyle ?? TextStyle(
                fontSize: size * 0.9,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            if (onTap != null) ...[
              const SizedBox(width: 2),
              Icon(
                Icons.arrow_drop_down,
                size: size + 4,
                color: AppColors.textSecondary,
              ),
            ],
          ],
        ),
      );
    }

    return onTap != null
        ? GestureDetector(onTap: onTap, child: starWidget)
        : starWidget;
  }

  List<Widget> _buildStars() {
    final List<Widget> stars = [];
    final int fullStars = rating.floor();
    final double remainder = rating - fullStars;

    for (int i = 0; i < 5; i++) {
      if (i < fullStars) {
        stars.add(_buildStar(Icons.star, activeColor));
      } else if (i == fullStars && remainder > 0) {
        stars.add(_buildHalfStar(remainder));
      } else {
        stars.add(_buildStar(Icons.star_border, inactiveColor));
      }
    }

    return stars;
  }

  Widget _buildStar(IconData icon, Color color) {
    return Icon(
      icon,
      size: size,
      color: color,
    );
  }

  Widget _buildHalfStar(double fraction) {
    return Stack(
      children: [
        Icon(
          Icons.star_border,
          size: size,
          color: inactiveColor,
        ),
        ClipRect(
          clipper: _HalfClipper(fraction),
          child: Icon(
            Icons.star,
            size: size,
            color: activeColor,
          ),
        ),
      ],
    );
  }
}

class _HalfClipper extends CustomClipper<Rect> {
  final double fraction;

  _HalfClipper(this.fraction);

  @override
  Rect getClip(Size size) {
    return Rect.fromLTRB(0, 0, size.width * fraction, size.height);
  }

  @override
  bool shouldReclip(_HalfClipper oldClipper) {
    return oldClipper.fraction != fraction;
  }
}

/// Interactive rating stars with tap support
class InteractiveRatingStars extends StatefulWidget {
  final double initialRating;
  final double size;
  final Color activeColor;
  final Color inactiveColor;
  final ValueChanged<double>? onRatingChanged;
  final bool allowHalfRating;

  const InteractiveRatingStars({
    super.key,
    this.initialRating = 0,
    this.size = 32,
    this.activeColor = AppColors.ratingStar,
    this.inactiveColor = AppColors.ratingStarEmpty,
    this.onRatingChanged,
    this.allowHalfRating = true,
  });

  @override
  State<InteractiveRatingStars> createState() => _InteractiveRatingStarsState();
}

class _InteractiveRatingStarsState extends State<InteractiveRatingStars>
    with SingleTickerProviderStateMixin {
  late double _currentRating;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _currentRating = widget.initialRating;
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleTap(int index) {
    double newRating;
    if (widget.allowHalfRating) {
      // Check if it's left or right half
      final RenderBox? box = context.findRenderObject() as RenderBox?;
      if (box != null) {
        final localPosition = box.globalToLocal(
          Offset(
            (index + 0.5) * widget.size,
            widget.size / 2,
          ),
        );
        newRating = localPosition.dx < widget.size / 2 ? index + 0.5 : index + 1.0;
      } else {
        newRating = index + 1.0;
      }
    } else {
      newRating = index + 1.0;
    }

    setState(() {
      _currentRating = newRating;
    });
    _animationController.forward().then((_) => _animationController.reverse());
    widget.onRatingChanged?.call(newRating);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        return GestureDetector(
          onTap: () => _handleTap(index),
          child: AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return Transform.scale(
                scale: index == _currentRating.floor()
                    ? _scaleAnimation.value
                    : 1.0,
                child: _buildStar(index),
              );
            },
          ),
        );
      }),
    );
  }

  Widget _buildStar(int index) {
    IconData icon;
    Color color;

    if (index < _currentRating.floor()) {
      icon = Icons.star;
      color = widget.activeColor;
    } else if (index == _currentRating.floor() && 
               _currentRating % 1 >= 0.5) {
      icon = Icons.star_half;
      color = widget.activeColor;
    } else {
      icon = Icons.star_border;
      color = widget.inactiveColor;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: Icon(
        icon,
        size: widget.size,
        color: color,
      ),
    );
  }
}

/// Compact rating badge for cards
class RatingBadge extends StatelessWidget {
  final double rating;
  final int reviewCount;
  final double size;

  const RatingBadge({
    super.key,
    required this.rating,
    this.reviewCount = 0,
    this.size = 14,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.star,
            size: size,
            color: Colors.white,
          ),
          const SizedBox(width: 4),
          Text(
            rating.toStringAsFixed(1),
            style: TextStyle(
              fontSize: size - 2,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          if (reviewCount > 0) ...[
            Text(
              ' ($reviewCount)',
              style: TextStyle(
                fontSize: size - 4,
                color: Colors.white.withValues(alpha: 0.9),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
