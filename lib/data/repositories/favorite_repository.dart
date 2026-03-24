import '../../data/models/favorite_model.dart';

/// Simple favorite repository interface for BLoC layer
abstract class FavoriteRepository {
  Future<List<FavoriteModel>> getFavorites({int page = 1});
  Future<bool> toggleFavorite(int hallId);
  Future<bool> isFavorite(int hallId);
  Future<FavoriteModel?> getFavoriteByHallId(int hallId);
  Future<void> removeFavorite(int hallId);
}
