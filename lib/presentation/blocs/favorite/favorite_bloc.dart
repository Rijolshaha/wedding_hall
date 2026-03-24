import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import '../../../data/repositories/favorite_repository.dart';
import 'favorite_event.dart';
import 'favorite_state.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  final FavoriteRepository _favoriteRepository;

  static const int _pageSize = 10;

  // Store favorite status cache
  final Map<int, bool> _favoriteStatusCache = {};

  FavoriteBloc({
    FavoriteRepository? favoriteRepository,
  })  : _favoriteRepository = favoriteRepository ?? GetIt.instance<FavoriteRepository>(),
        super(const FavoriteInitial()) {
    on<LoadFavorites>(_onLoadFavorites);
    on<LoadMoreFavorites>(_onLoadMoreFavorites);
    on<ToggleFavorite>(_onToggleFavorite);
    on<CheckFavoriteStatus>(_onCheckFavoriteStatus);
    on<RemoveFromFavorites>(_onRemoveFromFavorites);
    on<RefreshFavorites>(_onRefreshFavorites);
  }

  Future<void> _onLoadFavorites(
    LoadFavorites event,
    Emitter<FavoriteState> emit,
  ) async {
    emit(const FavoriteLoading());
    try {
      final favorites = await _favoriteRepository.getFavorites(
        page: event.page ?? 1,
      );

      // Update cache with all favorite statuses
      for (final fav in favorites) {
        _favoriteStatusCache[fav.hallId] = true;
      }

      emit(FavoritesLoaded(
        favorites: favorites,
        hasMore: favorites.length >= _pageSize,
        currentPage: event.page ?? 1,
        favoriteStatus: Map.from(_favoriteStatusCache),
      ));
    } catch (e) {
      emit(FavoriteError(e.toString()));
    }
  }

  Future<void> _onLoadMoreFavorites(
    LoadMoreFavorites event,
    Emitter<FavoriteState> emit,
  ) async {
    final currentState = state;
    if (currentState is! FavoritesLoaded || !currentState.hasMore) return;

    emit(FavoritesLoadingMore(favorites: currentState.favorites));

    try {
      final nextPage = currentState.currentPage + 1;
      final favorites = await _favoriteRepository.getFavorites(page: nextPage);

      // Update cache
      for (final fav in favorites) {
        _favoriteStatusCache[fav.hallId] = true;
      }

      emit(FavoritesLoaded(
        favorites: [...currentState.favorites, ...favorites],
        hasMore: favorites.length >= _pageSize,
        currentPage: nextPage,
        favoriteStatus: Map.from(_favoriteStatusCache),
      ));
    } catch (e) {
      emit(currentState);
    }
  }

  Future<void> _onToggleFavorite(
    ToggleFavorite event,
    Emitter<FavoriteState> emit,
  ) async {
    try {
      final newStatus = await _favoriteRepository.toggleFavorite(event.hallId);
      _favoriteStatusCache[event.hallId] = newStatus;

      final currentState = state;
      if (currentState is FavoritesLoaded) {
        List<FavoriteModel> newFavorites;
        if (newStatus) {
          // Adding to favorites
          final favorite = await _favoriteRepository.getFavoriteByHallId(event.hallId);
          if (favorite != null) {
            newFavorites = [favorite, ...currentState.favorites];
          } else {
            newFavorites = currentState.favorites;
          }
        } else {
          // Removing from favorites
          newFavorites = currentState.favorites
              .where((f) => f.hallId != event.hallId)
              .toList();
        }

        emit(currentState.copyWith(
          favorites: newFavorites,
          favoriteStatus: Map.from(_favoriteStatusCache),
        ));
      }

      emit(FavoriteToggled(hallId: event.hallId, isFavorite: newStatus));
    } catch (e) {
      emit(FavoriteError(e.toString()));
    }
  }

  Future<void> _onCheckFavoriteStatus(
    CheckFavoriteStatus event,
    Emitter<FavoriteState> emit,
  ) async {
    try {
      final isFavorite = await _favoriteRepository.isFavorite(event.hallId);
      _favoriteStatusCache[event.hallId] = isFavorite;

      emit(FavoriteStatusChecked(hallId: event.hallId, isFavorite: isFavorite));
    } catch (e) {
      // Silently fail for status check
    }
  }

  Future<void> _onRemoveFromFavorites(
    RemoveFromFavorites event,
    Emitter<FavoriteState> emit,
  ) async {
    final currentState = state;
    try {
      await _favoriteRepository.removeFavorite(event.hallId);
      _favoriteStatusCache[event.hallId] = false;

      if (currentState is FavoritesLoaded) {
        emit(currentState.copyWith(
          favorites: currentState.favorites
              .where((f) => f.hallId != event.hallId)
              .toList(),
          favoriteStatus: Map.from(_favoriteStatusCache),
        ));
      }

      emit(FavoriteRemoved(event.hallId));
    } catch (e) {
      emit(FavoriteError(e.toString()));
    }
  }

  Future<void> _onRefreshFavorites(
    RefreshFavorites event,
    Emitter<FavoriteState> emit,
  ) async {
    try {
      final favorites = await _favoriteRepository.getFavorites(page: 1);

      // Update cache
      for (final fav in favorites) {
        _favoriteStatusCache[fav.hallId] = true;
      }

      emit(FavoritesLoaded(
        favorites: favorites,
        hasMore: favorites.length >= _pageSize,
        currentPage: 1,
        favoriteStatus: Map.from(_favoriteStatusCache),
      ));
    } catch (e) {
      emit(FavoriteError(e.toString()));
    }
  }

  bool isFavorite(int hallId) {
    return _favoriteStatusCache[hallId] ?? false;
  }
}
