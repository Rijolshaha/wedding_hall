import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// Premium empty state widget with animations and illustrations
class EmptyState extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData icon;
  final Widget? action;
  final bool showAnimation;

  const EmptyState({
    super.key,
    required this.title,
    this.subtitle,
    this.icon = Icons.inbox_outlined,
    this.action,
    this.showAnimation = true,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildIcon(),
            const SizedBox(height: 24),
            Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 8),
              Text(
                subtitle!,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
            if (action != null) ...[
              const SizedBox(height: 24),
              action!,
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildIcon() {
    if (showAnimation) {
      return TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 1500),
        curve: Curves.easeInOut,
        builder: (context, value, child) {
          return Transform.scale(
            scale: 0.8 + (0.2 * value),
            child: Opacity(
              opacity: value,
              child: child,
            ),
          );
        },
        child: Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: AppColors.primaryLight.withValues(alpha: 0.3),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: 60,
            color: AppColors.primary,
          ),
        ),
      );
    }

    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        color: AppColors.primaryLight.withValues(alpha: 0.3),
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        size: 60,
        color: AppColors.primary,
      ),
    );
  }
}

/// Empty state for search results
class SearchEmptyState extends StatelessWidget {
  final String query;
  final VoidCallback? onClear;

  const SearchEmptyState({
    super.key,
    required this.query,
    this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      title: 'Natija topilmadi',
      subtitle: '"$query" uchun hech qanday natija topilmadi',
      icon: Icons.search_off,
      action: onClear != null
          ? TextButton.icon(
              onPressed: onClear,
              icon: const Icon(Icons.clear),
              label: const Text('Qidiruvni tozalash'),
            )
          : null,
    );
  }
}

/// Empty state for favorites
class FavoritesEmptyState extends StatelessWidget {
  final VoidCallback? onExplore;

  const FavoritesEmptyState({
    super.key,
    this.onExplore,
  });

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      title: 'Sevimlilar yo\'q',
      subtitle: 'Sevimli zallaringizni qo\'shing',
      icon: Icons.favorite_border,
      action: onExplore != null
          ? ElevatedButton.icon(
              onPressed: onExplore,
              icon: const Icon(Icons.explore),
              label: const Text('Kashf etish'),
            )
          : null,
    );
  }
}

/// Empty state for bookings
class BookingsEmptyState extends StatelessWidget {
  final VoidCallback? onBook;

  const BookingsEmptyState({
    super.key,
    this.onBook,
  });

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      title: 'Bronlar yo\'q',
      subtitle: 'Hali bron qilgan zallaringiz yo\'q',
      icon: Icons.calendar_today_outlined,
      action: onBook != null
          ? ElevatedButton.icon(
              onPressed: onBook,
              icon: const Icon(Icons.add),
              label: const Text('Zal bron qilish'),
            )
          : null,
    );
  }
}

/// Empty state for notifications
class NotificationsEmptyState extends StatelessWidget {
  const NotificationsEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyState(
      title: 'Bildirishnomalar yo\'q',
      subtitle: 'Yangi bildirishnomalaringiz tez orada paydo bo\'ladi',
      icon: Icons.notifications_none,
    );
  }
}

/// Empty state for reviews
class ReviewsEmptyState extends StatelessWidget {
  final VoidCallback? onAddReview;

  const ReviewsEmptyState({
    super.key,
    this.onAddReview,
  });

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      title: 'Izohlar yo\'q',
      subtitle: 'Birinchi bo\'lib izoh qoldiring',
      icon: Icons.rate_review_outlined,
      action: onAddReview != null
          ? OutlinedButton.icon(
              onPressed: onAddReview,
              icon: const Icon(Icons.edit),
              label: const Text('Izoh yozish'),
            )
          : null,
    );
  }
}
