import 'package:equatable/equatable.dart';

abstract class HallsEvent extends Equatable {
  const HallsEvent();

  @override
  List<Object?> get props => [];
}

/// FIX #6: Added missing events used in home_screen.dart:
/// - LoadCategories, ToggleFavorite
/// Fixed LoadHalls to include categoryId parameter
/// Fixed LoadMoreHalls to include optional search/categoryId

class LoadHalls extends HallsEvent {
  final int? page;
  final int? category;
  final int? categoryId; // alias for category, used in home_screen
  final String? search;
  final String? sortBy;
  final String? sortOrder;

  const LoadHalls({
    this.page = 1,
    this.category,
    this.categoryId,
    this.search,
    this.sortBy,
    this.sortOrder,
  });

  /// Returns whichever categoryId is set
  int? get resolvedCategory => categoryId ?? category;

  @override
  List<Object?> get props =>
      [page, category, categoryId, search, sortBy, sortOrder];
}

class LoadMoreHalls extends HallsEvent {
  final String? search;
  final int? categoryId;

  const LoadMoreHalls({this.search, this.categoryId});

  @override
  List<Object?> get props => [search, categoryId];
}

class RefreshHalls extends HallsEvent {
  const RefreshHalls();
}

class SearchHalls extends HallsEvent {
  final String query;

  const SearchHalls(this.query);

  @override
  List<Object?> get props => [query];
}

class FilterHallsByCategory extends HallsEvent {
  final int categoryId;

  const FilterHallsByCategory(this.categoryId);

  @override
  List<Object?> get props => [categoryId];
}

class SortHalls extends HallsEvent {
  final String sortBy;
  final String sortOrder;

  const SortHalls({required this.sortBy, required this.sortOrder});

  @override
  List<Object?> get props => [sortBy, sortOrder];
}

class ClearHallsFilters extends HallsEvent {
  const ClearHallsFilters();
}

/// FIX #6: New event — load categories for home screen carousel
class LoadCategories extends HallsEvent {
  const LoadCategories();
}

/// FIX #6: New event — toggle favorite from hall grid card
class ToggleFavorite extends HallsEvent {
  final int hallId;

  const ToggleFavorite(this.hallId);

  @override
  List<Object?> get props => [hallId];
}
