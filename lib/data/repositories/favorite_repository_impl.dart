import '../datasources/remote/favorite_service.dart';
import '../models/favorite_model.dart';
import 'favorite_repository.dart';

/// Implementation of [FavoriteRepository] — no Either/dartz
class FavoriteRepositoryImpl implements FavoriteRepository {
  final FavoriteService _favoriteService;

  FavoriteRepositoryImpl(this._favoriteService);

  @override
  Future<List<FavoriteModel>> getFavorites({int page = 1}) async {
    final result = await _favoriteService.getFavorites(page: page);
    return result.data;
  }

  @override
  Future<bool> toggleFavorite(int hallId) async {
    final result = await _favoriteService.toggleFavorite(
      hallId: hallId.toString(),
    );
    return result.isFavorite;
  }

  @override
  Future<bool> isFavorite(int hallId) async {
    return await _favoriteService.checkFavorite(hallId: hallId.toString());
  }

  @override
  Future<FavoriteModel?> getFavoriteByHallId(int hallId) async {
    try {
      final favorites = await getFavorites();
      return favorites.firstWhere((f) => f.hall == hallId);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> removeFavorite(int hallId) async {
    await _favoriteService.removeFavorite(hallId: hallId.toString());
  }
}
