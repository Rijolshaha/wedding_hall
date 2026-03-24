import 'package:equatable/equatable.dart';

abstract class FavoriteEvent extends Equatable {
  const FavoriteEvent();

  @override
  List<Object?> get props => [];
}

class LoadFavorites extends FavoriteEvent {
  final int? page;

  const LoadFavorites({this.page = 1});

  @override
  List<Object?> get props => [page];
}

class LoadMoreFavorites extends FavoriteEvent {
  const LoadMoreFavorites();
}

class ToggleFavorite extends FavoriteEvent {
  final int hallId;

  const ToggleFavorite(this.hallId);

  @override
  List<Object?> get props => [hallId];
}

class CheckFavoriteStatus extends FavoriteEvent {
  final int hallId;

  const CheckFavoriteStatus(this.hallId);

  @override
  List<Object?> get props => [hallId];
}

class RemoveFromFavorites extends FavoriteEvent {
  final int hallId;

  const RemoveFromFavorites(this.hallId);

  @override
  List<Object?> get props => [hallId];
}

class RefreshFavorites extends FavoriteEvent {
  const RefreshFavorites();
}
