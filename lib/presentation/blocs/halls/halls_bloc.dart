import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import '../../../data/repositories/hall_repository.dart';
import '../../../data/repositories/favorite_repository.dart';
import 'halls_event.dart';
import 'halls_state.dart';

class HallsBloc extends Bloc<HallsEvent, HallsState> {
  final HallRepository _hallRepository;
  final FavoriteRepository _favoriteRepository;

  static const int _pageSize = 10;

  int? _currentCategory;
  String? _currentSearch;
  String? _currentSortBy;
  String? _currentSortOrder;

  HallsBloc({
    HallRepository? hallRepository,
    FavoriteRepository? favoriteRepository,
  })  : _hallRepository = hallRepository ?? GetIt.instance<HallRepository>(),
        _favoriteRepository =
            favoriteRepository ?? GetIt.instance<FavoriteRepository>(),
        super(const HallsInitial()) {
    on<LoadHalls>(_onLoadHalls);
    on<LoadMoreHalls>(_onLoadMoreHalls);
    on<RefreshHalls>(_onRefreshHalls);
    on<SearchHalls>(_onSearchHalls);
    on<FilterHallsByCategory>(_onFilterHallsByCategory);
    on<SortHalls>(_onSortHalls);
    on<ClearHallsFilters>(_onClearHallsFilters);
    // FIX #6: Register new events
    on<LoadCategories>(_onLoadCategories);
    on<ToggleFavorite>(_onToggleFavorite);
  }

  Future<void> _onLoadHalls(
    LoadHalls event,
    Emitter<HallsState> emit,
  ) async {
    emit(const HallsLoading());
    try {
      // FIX #6: Use resolvedCategory (supports both category and categoryId)
      _currentCategory = event.resolvedCategory;
      _currentSearch = event.search;
      _currentSortBy = event.sortBy;
      _currentSortOrder = event.sortOrder;

      final response = await _hallRepository.getHalls(
        page: event.page ?? 1,
        category: _currentCategory,
        search: _currentSearch,
        sortBy: _currentSortBy,
        sortOrder: _currentSortOrder,
      );

      // Load categories and favorites in parallel
      final categories = await _hallRepository.getCategories();
      final favoriteIds = await _loadFavoriteIds();

      // Featured halls: top rated (avgRating >= 4.5)
      final featuredHalls = response.data
          .where((h) => (h.avgRating ?? 0) >= 4.5)
          .take(5)
          .toList();

      emit(HallsLoaded(
        halls: response.data,
        featuredHalls: featuredHalls,
        categories: categories,
        favoriteIds: favoriteIds,
        hasReachedMax: response.data.length < _pageSize,
        currentPage: event.page ?? 1,
        categoryId: _currentCategory,
        searchQuery: _currentSearch,
      ));
    } catch (e) {
      emit(HallsError(e.toString()));
    }
  }

  Future<void> _onLoadMoreHalls(
    LoadMoreHalls event,
    Emitter<HallsState> emit,
  ) async {
    final currentState = state;
    if (currentState is! HallsLoaded || currentState.hasReachedMax) return;

    emit(HallsLoadingMore(
      halls: currentState.halls,
      currentPage: currentState.currentPage,
    ));

    try {
      final nextPage = currentState.currentPage + 1;
      final response = await _hallRepository.getHalls(
        page: nextPage,
        category: _currentCategory,
        search: _currentSearch,
        sortBy: _currentSortBy,
        sortOrder: _currentSortOrder,
      );

      emit(currentState.copyWith(
        halls: [...currentState.halls, ...response.data],
        hasReachedMax: response.data.length < _pageSize,
        currentPage: nextPage,
      ));
    } catch (e) {
      emit(currentState);
    }
  }

  Future<void> _onRefreshHalls(
    RefreshHalls event,
    Emitter<HallsState> emit,
  ) async {
    try {
      final response = await _hallRepository.getHalls(
        page: 1,
        category: _currentCategory,
        search: _currentSearch,
        sortBy: _currentSortBy,
        sortOrder: _currentSortOrder,
      );

      final currentState = state;
      final categories = currentState is HallsLoaded
          ? currentState.categories
          : await _hallRepository.getCategories();
      final favoriteIds = await _loadFavoriteIds();
      final featuredHalls = response.data
          .where((h) => (h.avgRating ?? 0) >= 4.5)
          .take(5)
          .toList();

      emit(HallsLoaded(
        halls: response.data,
        featuredHalls: featuredHalls,
        categories: categories,
        favoriteIds: favoriteIds,
        hasReachedMax: response.data.length < _pageSize,
        currentPage: 1,
        categoryId: _currentCategory,
        searchQuery: _currentSearch,
      ));
    } catch (e) {
      emit(HallsError(e.toString()));
    }
  }

  Future<void> _onSearchHalls(
    SearchHalls event,
    Emitter<HallsState> emit,
  ) async {
    _currentSearch = event.query.isNotEmpty ? event.query : null;
    add(LoadHalls(
      page: 1,
      search: _currentSearch,
      category: _currentCategory,
      sortBy: _currentSortBy,
      sortOrder: _currentSortOrder,
    ));
  }

  Future<void> _onFilterHallsByCategory(
    FilterHallsByCategory event,
    Emitter<HallsState> emit,
  ) async {
    _currentCategory = event.categoryId;
    add(LoadHalls(
      page: 1,
      category: _currentCategory,
      search: _currentSearch,
      sortBy: _currentSortBy,
      sortOrder: _currentSortOrder,
    ));
  }

  Future<void> _onSortHalls(
    SortHalls event,
    Emitter<HallsState> emit,
  ) async {
    _currentSortBy = event.sortBy;
    _currentSortOrder = event.sortOrder;
    add(LoadHalls(
      page: 1,
      category: _currentCategory,
      search: _currentSearch,
      sortBy: _currentSortBy,
      sortOrder: _currentSortOrder,
    ));
  }

  Future<void> _onClearHallsFilters(
    ClearHallsFilters event,
    Emitter<HallsState> emit,
  ) async {
    _currentCategory = null;
    _currentSearch = null;
    _currentSortBy = null;
    _currentSortOrder = null;
    add(const LoadHalls(page: 1));
  }

  /// FIX #6: Handle LoadCategories event
  Future<void> _onLoadCategories(
    LoadCategories event,
    Emitter<HallsState> emit,
  ) async {
    try {
      final categories = await _hallRepository.getCategories();
      final favoriteIds = await _loadFavoriteIds();

      // Also trigger halls load
      final response = await _hallRepository.getHalls(page: 1);
      final featuredHalls = response.data
          .where((h) => (h.avgRating ?? 0) >= 4.5)
          .take(5)
          .toList();

      emit(HallsLoaded(
        halls: response.data,
        featuredHalls: featuredHalls,
        categories: categories,
        favoriteIds: favoriteIds,
        hasReachedMax: response.data.length < _pageSize,
        currentPage: 1,
      ));
    } catch (e) {
      emit(HallsError(e.toString()));
    }
  }

  /// FIX #6: Handle ToggleFavorite event
  Future<void> _onToggleFavorite(
    ToggleFavorite event,
    Emitter<HallsState> emit,
  ) async {
    final currentState = state;
    if (currentState is! HallsLoaded) return;

    try {
      final isFav = await _favoriteRepository.toggleFavorite(event.hallId);
      final newFavoriteIds = Set<int>.from(currentState.favoriteIds);
      if (isFav) {
        newFavoriteIds.add(event.hallId);
      } else {
        newFavoriteIds.remove(event.hallId);
      }
      emit(currentState.copyWith(favoriteIds: newFavoriteIds));
    } catch (_) {
      // Silently fail — UI stays as-is
    }
  }

  Future<Set<int>> _loadFavoriteIds() async {
    try {
      final favorites = await _favoriteRepository.getFavorites();
      return favorites.map((f) => f.hallId ?? 0).toSet()..remove(0);
    } catch (_) {
      return {};
    }
  }
}
