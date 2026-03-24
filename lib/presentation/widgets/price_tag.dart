import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../core/constants/app_colors.dart';

/// Premium formatted price widget with currency formatting
class PriceTag extends StatelessWidget {
  final double? price;
  final String? suffix;
  final TextStyle? style;
  final Color? color;
  final bool showPerSeat;
  final FontWeight? fontWeight;
  final double fontSize;

  const PriceTag({
    super.key,
    required this.price,
    this.suffix,
    this.style,
    this.color,
    this.showPerSeat = false,
    this.fontWeight,
    this.fontSize = 16,
  });

  @override
  Widget build(BuildContext context) {
    if (price == null) {
      return Text(
        'Narx belgilanmagan',
        style: style ?? TextStyle(
          fontSize: fontSize,
          fontWeight: fontWeight ?? FontWeight.w500,
          color: color ?? AppColors.textSecondary,
        ),
      );
    }

    final formatter = NumberFormat('#,###', 'uz_UZ');
    final formattedPrice = formatter.format(price!.toInt());
    
    final defaultStyle = TextStyle(
      fontSize: fontSize,
      fontWeight: fontWeight ?? FontWeight.bold,
      color: color ?? AppColors.primary,
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          formattedPrice,
          style: style != null 
              ? style!.copyWith(color: color ?? AppColors.primary)
              : defaultStyle,
        ),
        const SizedBox(width: 2),
        Text(
          suffix ?? 'so\'m',
          style: TextStyle(
            fontSize: fontSize * 0.7,
            fontWeight: FontWeight.w500,
            color: color ?? AppColors.primary,
          ),
        ),
        if (showPerSeat) ...[
          const SizedBox(width: 4),
          Text(
            '/ kishi',
            style: TextStyle(
              fontSize: fontSize * 0.65,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ],
    );
  }
}

/// Price range widget for displaying min-max prices
class PriceRange extends StatelessWidget {
  final double? minPrice;
  final double? maxPrice;
  final TextStyle? style;
  final bool compact;

  const PriceRange({
    super.key,
    this.minPrice,
    this.maxPrice,
    this.style,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat('#,###', 'uz_UZ');
    
    String priceText;
    if (minPrice == null && maxPrice == null) {
      priceText = 'Narx belgilanmagan';
    } else if (minPrice == maxPrice || maxPrice == null) {
      priceText = '${formatter.format(minPrice!.toInt())} so\'m';
    } else if (minPrice == null) {
      priceText = '${formatter.format(maxPrice!.toInt())} so\'m gacha';
    } else {
      if (compact) {
        priceText = '${formatter.format(minPrice!.toInt())} - ${formatter.format(maxPrice!.toInt())}';
      } else {
        priceText = '${formatter.format(minPrice!.toInt())} dan ${formatter.format(maxPrice!.toInt())} so\'m gacha';
      }
    }

    return Text(
      priceText,
      style: style ?? TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.textSecondary,
      ),
    );
  }
}

/// Premium price card with gradient background
class PremiumPriceCard extends StatelessWidget {
  final double? price;
  final String? label;
  final bool isHighlighted;
  final VoidCallback? onTap;

  const PremiumPriceCard({
    super.key,
    required this.price,
    this.label,
    this.isHighlighted = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          gradient: isHighlighted
              ? const LinearGradient(
                  colors: [AppColors.primary, AppColors.secondary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: isHighlighted ? null : AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (label != null) ...[
              Text(
                label!,
                style: TextStyle(
                  fontSize: 12,
                  color: isHighlighted ? Colors.white70 : AppColors.textSecondary,
                ),
              ),
              const SizedBox(width: 8),
            ],
            PriceTag(
              price: price,
              color: isHighlighted ? Colors.white : null,
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
      ),
    );
  }
}

/// Animated price counter for smooth number transitions
class AnimatedPriceCounter extends StatelessWidget {
  final double price;
  final Duration duration;
  final TextStyle? style;

  const AnimatedPriceCounter({
    super.key,
    required this.price,
    this.duration = const Duration(milliseconds: 500),
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: price),
      duration: duration,
      builder: (context, value, child) {
        return PriceTag(
          price: value,
          style: style,
        );
      },
    );
  }
}

/// Total price calculator with breakdown
class PriceCalculator extends StatelessWidget {
  final double pricePerSeat;
  final int guestCount;
  final bool showBreakdown;

  const PriceCalculator({
    super.key,
    required this.pricePerSeat,
    required this.guestCount,
    this.showBreakdown = true,
  });

  @override
  Widget build(BuildContext context) {
    final total = pricePerSeat * guestCount;
    final formatter = NumberFormat('#,###', 'uz_UZ');

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Narx hisoblash',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          if (showBreakdown) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '1 kishi uchun:',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
                Text(
                  '${formatter.format(pricePerSeat.toInt())} so\'m',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Mehmonlar soni:',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
                Text(
                  '$guestCount kishi',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
              ],
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Divider(height: 1),
            ),
          ],
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Jami:',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              AnimatedPriceCounter(
                price: total,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
