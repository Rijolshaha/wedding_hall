import 'package:equatable/equatable.dart';
import '../../../data/models/favorite_model.dart';

abstract class FavoriteState extends Equatable {
  const FavoriteState();

  @override
  List<Object?> get props => [];
}

class FavoriteInitial extends FavoriteState {
  const FavoriteInitial();
}

class FavoriteLoading extends FavoriteState {
  const FavoriteLoading();
}

class FavoritesLoaded extends FavoriteState {
  final List<FavoriteModel> favorites;
  final bool hasMore;
  final int currentPage;
  final Map<int, bool> favoriteStatus;

  const FavoritesLoaded({
    required this.favorites,
    this.hasMore = true,
    this.currentPage = 1,
    this.favoriteStatus = const {},
  });

  @override
  List<Object?> get props => [favorites, hasMore, currentPage, favoriteStatus];

  FavoritesLoaded copyWith({
    List<FavoriteModel>? favorites,
    bool? hasMore,
    int? currentPage,
    Map<int, bool>? favoriteStatus,
  }) {
    return FavoritesLoaded(
      favorites: favorites ?? this.favorites,
      hasMore: hasMore ?? this.hasMore,
      currentPage: currentPage ?? this.currentPage,
      favoriteStatus: favoriteStatus ?? this.favoriteStatus,
    );
  }
}

class FavoritesLoadingMore extends FavoriteState {
  final List<FavoriteModel> favorites;

  const FavoritesLoadingMore({required this.favorites});

  @override
  List<Object?> get props => [favorites];
}

class FavoriteToggled extends FavoriteState {
  final int hallId;
  final bool isFavorite;

  const FavoriteToggled({
    required this.hallId,
    required this.isFavorite,
  });

  @override
  List<Object?> get props => [hallId, isFavorite];
}

class FavoriteStatusChecked extends FavoriteState {
  final int hallId;
  final bool isFavorite;

  const FavoriteStatusChecked({
    required this.hallId,
    required this.isFavorite,
  });

  @override
  List<Object?> get props => [hallId, isFavorite];
}

class FavoriteRemoved extends FavoriteState {
  final int hallId;

  const FavoriteRemoved(this.hallId);

  @override
  List<Object?> get props => [hallId];
}

class FavoriteError extends FavoriteState {
  final String message;

  const FavoriteError(this.message);

  @override
  List<Object?> get props => [message];
}
