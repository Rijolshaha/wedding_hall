import 'package:equatable/equatable.dart';
import '../../../data/models/hall_model.dart';
import '../../../data/models/category_model.dart';

abstract class HallsState extends Equatable {
  const HallsState();

  @override
  List<Object?> get props => [];
}

class HallsInitial extends HallsState {
  const HallsInitial();
}

class HallsLoading extends HallsState {
  const HallsLoading();
}

/// FIX #5: Added missing fields used in home_screen.dart:
/// - categories, featuredHalls, favoriteIds, notificationsCount, hasReachedMax
class HallsLoaded extends HallsState {
  final List<HallModel> halls;
  final List<HallModel> featuredHalls;
  final List<CategoryModel> categories;
  final Set<int> favoriteIds;
  final int notificationsCount;
  final bool hasReachedMax;
  final int currentPage;
  final int? categoryId;
  final String? searchQuery;

  const HallsLoaded({
    required this.halls,
    this.featuredHalls = const [],
    this.categories = const [],
    this.favoriteIds = const {},
    this.notificationsCount = 0,
    this.hasReachedMax = false,
    this.currentPage = 1,
    this.categoryId,
    this.searchQuery,
  });

  /// Alias for backwards compatibility — hasMore = !hasReachedMax
  bool get hasMore => !hasReachedMax;

  @override
  List<Object?> get props => [
        halls,
        featuredHalls,
        categories,
        favoriteIds,
        notificationsCount,
        hasReachedMax,
        currentPage,
        categoryId,
        searchQuery,
      ];

  HallsLoaded copyWith({
    List<HallModel>? halls,
    List<HallModel>? featuredHalls,
    List<CategoryModel>? categories,
    Set<int>? favoriteIds,
    int? notificationsCount,
    bool? hasReachedMax,
    int? currentPage,
    int? categoryId,
    String? searchQuery,
  }) {
    return HallsLoaded(
      halls: halls ?? this.halls,
      featuredHalls: featuredHalls ?? this.featuredHalls,
      categories: categories ?? this.categories,
      favoriteIds: favoriteIds ?? this.favoriteIds,
      notificationsCount: notificationsCount ?? this.notificationsCount,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      currentPage: currentPage ?? this.currentPage,
      categoryId: categoryId ?? this.categoryId,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

class HallsLoadingMore extends HallsState {
  final List<HallModel> halls;
  final int currentPage;

  const HallsLoadingMore({
    required this.halls,
    required this.currentPage,
  });

  @override
  List<Object?> get props => [halls, currentPage];
}

class HallsError extends HallsState {
  final String message;

  const HallsError(this.message);

  @override
  List<Object?> get props => [message];
}
