import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../blocs/halls/halls_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/category_model.dart';
import '../../../data/models/hall_model.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/shimmer_loading.dart';
import 'widgets/widgets.dart';

// Custom Error State Widget
class AppErrorState extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  
  const AppErrorState({
    super.key,
    required this.message,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: AppColors.error.withOpacity(0.7),
            ),
            const SizedBox(height: 16),
            Text(
              'Xatolik yuz berdi',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Qayta urinish'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Premium Home Screen with all UI components
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  
  String _searchQuery = '';
  CategoryModel? _selectedCategory;
  String _sortBy = 'rating'; // rating, price_low, price_high, newest

  @override
  void initState() {
    super.initState();
    _loadData();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _loadData() {
    context.read<HallsBloc>().add(LoadCategories());
  }

  void _onScroll() {
    if (_isBottom) {
      final state = context.read<HallsBloc>().state;
      if (state is HallsLoaded && !state.hasReachedMax) {
        context.read<HallsBloc>().add(LoadMoreHalls(
          search: _searchQuery,
          categoryId: _selectedCategory?.id,
        ));
      }
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  void _onSearch(String query) {
    setState(() {
      _searchQuery = query;
    });
    context.read<HallsBloc>().add(LoadHalls(
      search: query,
      categoryId: _selectedCategory?.id,
    ));
  }

  void _onCategorySelected(CategoryModel category) {
    setState(() {
      _selectedCategory = category.id == 0 ? null : category;
    });
    context.read<HallsBloc>().add(LoadHalls(
      search: _searchQuery,
      categoryId: _selectedCategory?.id,
    ));
  }

  void _onSortChanged(String sortBy) {
    setState(() {
      _sortBy = sortBy;
    });
    context.read<HallsBloc>().add(LoadHalls(
      search: _searchQuery,
      categoryId: _selectedCategory?.id,
    ));
  }

  void _showSortOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _SortBottomSheet(
        currentSort: _sortBy,
        onSortChanged: _onSortChanged,
      ),
    );
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _FilterSheet(
        selectedCategory: _selectedCategory,
        onCategorySelected: _onCategorySelected,
        onApply: () => Navigator.pop(context),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Custom AppBar
          BlocBuilder<HallsBloc, HallsState>(
            builder: (context, state) {
              int notificationCount = 0;
              if (state is HallsLoaded) {
                notificationCount = state.notificationsCount;
              }
              return HomeAppBar(
                notificationCount: notificationCount,
                onNotificationTap: () {
                  // Navigate to notifications
                },
                onProfileTap: () {
                  // Navigate to profile
                },
              );
            },
          ),
          // Content
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                _loadData();
              },
              color: AppColors.primary,
              child: CustomScrollView(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  // Search Bar
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: PremiumSearchBar(
                        controller: _searchController,
                        hintText: 'Zallarni qidirish...',
                        onChanged: _onSearch,
                        onClear: () => _onSearch(''),
                        onFilterTap: _showFilterSheet,
                      ),
                    ),
                  ),
                  // Category Carousel
                  SliverToBoxAdapter(
                    child: BlocBuilder<HallsBloc, HallsState>(
                      builder: (context, state) {
                        List<CategoryModel> categories = [];
                        if (state is HallsLoaded) {
                          categories = state.categories;
                        }
                        if (categories.isEmpty) {
                          return const SizedBox.shrink();
                        }
                        return CategoryCarousel(
                          categories: categories,
                          selectedIndex: _selectedCategory?.id == null
                              ? 0
                              : categories.indexWhere(
                                      (c) => c.id == _selectedCategory!.id) +
                                  1,
                          onCategorySelected: _onCategorySelected,
                        );
                      },
                    ),
                  ),
                  // Featured Section Header
                  const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(16, 24, 16, 12),
                      child: Text(
                        'Tavsiya etilgan 👑',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                  // Featured Carousel
                  SliverToBoxAdapter(
                    child: BlocBuilder<HallsBloc, HallsState>(
                      builder: (context, state) {
                        if (state is HallsLoading) {
                          return const SizedBox(
                            height: 200,
                            child: Center(
                              child: CircularProgressIndicator(
                                color: AppColors.primary,
                              ),
                            ),
                          );
                        }
                        if (state is HallsLoaded) {
                          if (state.featuredHalls.isEmpty) {
                            return const SizedBox.shrink();
                          }
                          return FeaturedCarousel(
                            halls: state.featuredHalls,
                            onHallTap: (hall) {
                              context.push('/hall/${hall.id}');
                            },
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                  // All Halls Section Header
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Barcha zallar',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          TextButton.icon(
                            onPressed: _showSortOptions,
                            icon: const Icon(Icons.sort, size: 18),
                            label: Text(_getSortLabel()),
                            style: TextButton.styleFrom(
                              foregroundColor: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Halls Grid
                  BlocBuilder<HallsBloc, HallsState>(
                    builder: (context, state) {
                      if (state is HallsLoading) {
                        return SliverPadding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          sliver: SliverGrid(
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.72,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                            ),
                            delegate: SliverChildBuilderDelegate(
                              (context, index) => const HallCardShimmer(),
                              childCount: 6,
                            ),
                          ),
                        );
                      }

                      if (state is HallsError) {
                        return SliverFillRemaining(
                          child: AppErrorState(
                            message: state.message,
                            onRetry: _loadData,
                          ),
                        );
                      }

                      if (state is HallsLoaded) {
                        if (state.halls.isEmpty) {
                          if (_searchQuery.isNotEmpty) {
                            return SliverFillRemaining(
                              child: SearchEmptyState(
                                query: _searchQuery,
                                onClear: () {
                                  _searchController.clear();
                                  _onSearch('');
                                },
                              ),
                            );
                          }
                          return const SliverFillRemaining(
                            child: EmptyState(
                              title: 'Zallar topilmadi',
                              subtitle: 'Hali zallar qo\'shilmagan',
                              icon: Icons.home_outlined,
                            ),
                          );
                        }

                        return SliverPadding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          sliver: SliverGrid(
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.72,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                            ),
                            delegate: SliverChildBuilderDelegate(
                              (context, index) {
                                if (index >= state.halls.length) {
                                  return const HallCardShimmer();
                                }
                                final hall = state.halls[index];
                                return HallGridCard(
                                  hall: hall,
                                  isFavorite: state.favoriteIds
                                      .contains(hall.id),
                                  onTap: () {
                                    context.push('/hall/${hall.id}');
                                  },
                                  onFavoriteTap: () {
                                    context
                                        .read<HallsBloc>()
                                        .add(ToggleFavorite(hall.id));
                                  },
                                );
                              },
                              childCount: state.halls.length +
                                  (state.hasReachedMax ? 0 : 4),
                            ),
                          ),
                        );
                      }

                      return const SliverToBoxAdapter(child: SizedBox.shrink());
                    },
                  ),
                  // Bottom padding
                  const SliverToBoxAdapter(
                    child: SizedBox(height: 20),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getSortLabel() {
    switch (_sortBy) {
      case 'rating':
        return 'Reyting';
      case 'price_low':
        return 'Arzon';
      case 'price_high':
        return 'Qimmat';
      case 'newest':
        return 'Yangi';
      default:
        return 'Tartibla';
    }
  }
}

class _SortBottomSheet extends StatelessWidget {
  final String currentSort;
  final ValueChanged<String> onSortChanged;

  const _SortBottomSheet({
    required this.currentSort,
    required this.onSortChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Saralash',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          _SortOption(
            icon: Icons.star,
            label: 'Reyting bo\'yicha',
            value: 'rating',
            currentValue: currentSort,
            onTap: () {
              onSortChanged('rating');
              Navigator.pop(context);
            },
          ),
          _SortOption(
            icon: Icons.arrow_downward,
            label: 'Narx o\'sish bo\'yicha',
            value: 'price_low',
            currentValue: currentSort,
            onTap: () {
              onSortChanged('price_low');
              Navigator.pop(context);
            },
          ),
          _SortOption(
            icon: Icons.arrow_upward,
            label: 'Narx kamayish bo\'yicha',
            value: 'price_high',
            currentValue: currentSort,
            onTap: () {
              onSortChanged('price_high');
              Navigator.pop(context);
            },
          ),
          _SortOption(
            icon: Icons.access_time,
            label: 'Yangi qo\'shilgan',
            value: 'newest',
            currentValue: currentSort,
            onTap: () {
              onSortChanged('newest');
              Navigator.pop(context);
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _SortOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String currentValue;
  final VoidCallback onTap;

  const _SortOption({
    required this.icon,
    required this.label,
    required this.value,
    required this.currentValue,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = value == currentValue;
    return ListTile(
      leading: Icon(
        icon,
        color: isSelected ? AppColors.primary : AppColors.textSecondary,
      ),
      title: Text(
        label,
        style: TextStyle(
          color: isSelected ? AppColors.primary : AppColors.textPrimary,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      trailing: isSelected
          ? const Icon(Icons.check, color: AppColors.primary)
          : null,
      onTap: onTap,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}

class _FilterSheet extends StatelessWidget {
  final CategoryModel? selectedCategory;
  final ValueChanged<CategoryModel> onCategorySelected;
  final VoidCallback onApply;

  const _FilterSheet({
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.onApply,
  });

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      maxChildSize: 0.9,
      minChildSize: 0.4,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Filtrlar',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      onCategorySelected(
                          const CategoryModel(id: 0, name: 'Barchasi'));
                      onApply();
                    },
                    child: const Text('Tozalash'),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                'Kategoriyalar',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView(
                  controller: scrollController,
                  children: [
                    _FilterCategory(
                      label: 'Barchasi',
                      isSelected: selectedCategory == null,
                      onTap: () => onCategorySelected(
                          const CategoryModel(id: 0, name: 'Barchasi')),
                    ),
                    _FilterCategory(
                      label: 'Qal\'a',
                      icon: '🏰',
                      isSelected: selectedCategory?.name == 'Qal\'a',
                      onTap: () =>
                          onCategorySelected(const CategoryModel(id: 1, name: 'Qal\'a')),
                    ),
                    _FilterCategory(
                      label: 'Bog\'',
                      icon: '🌳',
                      isSelected: selectedCategory?.name == 'Bog\'',
                      onTap: () =>
                          onCategorySelected(const CategoryModel(id: 2, name: 'Bog\'')),
                    ),
                    _FilterCategory(
                      label: 'Saroy',
                      icon: '🏛️',
                      isSelected: selectedCategory?.name == 'Saroy',
                      onTap: () =>
                          onCategorySelected(const CategoryModel(id: 3, name: 'Saroy')),
                    ),
                    _FilterCategory(
                      label: 'Mehmonxona',
                      icon: '🏨',
                      isSelected: selectedCategory?.name == 'Mehmonxona',
                      onTap: () =>
                          onCategorySelected(const CategoryModel(id: 4, name: 'Mehmonxona')),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onApply,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Qo\'llash',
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
      },
    );
  }
}

class _FilterCategory extends StatelessWidget {
  final String label;
  final String? icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterCategory({
    required this.label,
    this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: icon != null
          ? Text(icon!, style: const TextStyle(fontSize: 24))
          : const Icon(Icons.check_box_outline_blank),
      title: Text(label),
      trailing: isSelected
          ? const Icon(Icons.check_circle, color: AppColors.primary)
          : null,
      selected: isSelected,
      selectedTileColor: AppColors.primaryLight.withValues(alpha: 0.2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      onTap: onTap,
    );
  }
}
