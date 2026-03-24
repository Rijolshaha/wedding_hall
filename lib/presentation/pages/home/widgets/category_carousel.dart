import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../data/models/category_model.dart';

/// Premium horizontal category carousel with animations
class CategoryCarousel extends StatefulWidget {
  final List<CategoryModel> categories;
  final int? selectedIndex;
  final ValueChanged<CategoryModel>? onCategorySelected;
  final bool showAllOption;
  final String allLabel;

  const CategoryCarousel({
    super.key,
    required this.categories,
    this.selectedIndex,
    this.onCategorySelected,
    this.showAllOption = true,
    this.allLabel = 'Barchasi',
  });

  @override
  State<CategoryCarousel> createState() => _CategoryCarouselState();
}

class _CategoryCarouselState extends State<CategoryCarousel> {
  late ScrollController _scrollController;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _selectedIndex = widget.selectedIndex ?? 0;
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final allCategories = [
      CategoryModel(id: 0, name: widget.allLabel, icon: 'all'),
      ...widget.categories,
    ];

    return SizedBox(
      height: 90,
      child: ListView.builder(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        itemCount: allCategories.length,
        itemBuilder: (context, index) {
          final category = allCategories[index];
          final isSelected = _selectedIndex == index;

          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: _CategoryChip(
              category: category,
              isSelected: isSelected,
              onTap: () {
                setState(() {
                  _selectedIndex = index;
                });
                widget.onCategorySelected?.call(category);
              },
            ),
          );
        },
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final CategoryModel category;
  final bool isSelected;
  final VoidCallback? onTap;

  const _CategoryChip({
    required this.category,
    required this.isSelected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(
                  colors: [AppColors.primary, AppColors.secondary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: isSelected ? null : AppColors.surface,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? AppColors.primary.withValues(alpha: 0.4)
                  : AppColors.shadow,
              blurRadius: isSelected ? 8 : 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _CategoryIcon(
              icon: category.icon,
              isSelected: isSelected,
            ),
            const SizedBox(width: 8),
            Text(
              category.name,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected ? Colors.white : AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryIcon extends StatelessWidget {
  final String? icon;
  final bool isSelected;

  const _CategoryIcon({
    required this.icon,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: isSelected
            ? Colors.white.withValues(alpha: 0.2)
            : AppColors.primaryLight.withValues(alpha: 0.5),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          _getIconEmoji(),
          style: const TextStyle(fontSize: 16),
        ),
      ),
    );
  }

  String _getIconEmoji() {
    switch (icon?.toLowerCase()) {
      case 'all':
        return '✨';
      case 'castle':
        return '🏰';
      case 'garden':
        return '🌳';
      case 'palace':
        return '🏛️';
      case 'hotel':
        return '🏨';
      case 'restaurant':
        return '🍽️';
      case 'outdoor':
        return '⛺';
      case 'beach':
        return '🏖️';
      case 'mountain':
        return '⛰️';
      case 'vintage':
        return '🎭';
      default:
        return '🏠';
    }
  }
}

/// Category filter chips row (horizontal wrap)
class CategoryFilterChips extends StatelessWidget {
  final List<CategoryModel> categories;
  final int? selectedIndex;
  final ValueChanged<CategoryModel>? onCategorySelected;
  final bool showAllOption;
  final String allLabel;

  const CategoryFilterChips({
    super.key,
    required this.categories,
    this.selectedIndex,
    this.onCategorySelected,
    this.showAllOption = true,
    this.allLabel = 'Barchasi',
  });

  @override
  Widget build(BuildContext context) {
    final allCategories = [
      CategoryModel(id: 0, name: allLabel, icon: 'all'),
      ...widget.categories,
    ];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: allCategories.asMap().entries.map((entry) {
        final index = entry.key;
        final category = entry.value;
        final isSelected = _selectedIndex == index;

        return FilterChip(
          selected: isSelected,
          label: Text(category.name),
          avatar: Text(_getIconEmoji(category.icon)),
          onSelected: (_) {
            widget.onCategorySelected?.call(category);
          },
          backgroundColor: AppColors.surface,
          selectedColor: AppColors.primaryLight,
          checkmarkColor: AppColors.primary,
          labelStyle: TextStyle(
            color: isSelected ? AppColors.primary : AppColors.textPrimary,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
              color: isSelected ? AppColors.primary : AppColors.border,
            ),
          ),
        );
      }).toList(),
    );
  }

  int get _selectedIndex => selectedIndex ?? 0;

  String _getIconEmoji(String? icon) {
    switch (icon?.toLowerCase()) {
      case 'all':
        return '✨';
      case 'castle':
        return '🏰';
      case 'garden':
        return '🌳';
      case 'palace':
        return '🏛️';
      case 'hotel':
        return '🏨';
      default:
        return '🏠';
    }
  }
}
