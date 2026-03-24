import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../models/favorite_model.dart';
import '../../models/paginated_response.dart';

part 'favorite_service.g.dart';

/// Favorite service interface for managing user favorites (saved halls)
@RestApi()
abstract class FavoriteService {
  /// Factory constructor to create FavoriteService with Dio client
  factory FavoriteService(Dio dio, {String baseUrl}) = _FavoriteService;

  /// Get paginated list of user's favorite halls
  /// 
  /// Parameters:
  /// - [page]: Page number for pagination
  @GET('api/v1/reviews/favorites/')
  Future<PaginatedResponse<FavoriteModel>> getFavorites({
    @Query('page') int? page,
  });

  /// Check if a hall is in user's favorites
  /// 
  /// Parameters:
  /// - [hallId]: The hall ID to check
  @GET('api/v1/reviews/favorites/check/')
  Future<bool> checkFavorite({
    @Query('hall') required String hallId,
  });

  /// Add a hall to favorites
  /// 
  /// Parameters:
  /// - [hallId]: The hall ID to add
  @POST('api/v1/reviews/favorites/')
  Future<FavoriteModel> addFavorite({
    @Field('hall') required String hallId,
  });

  /// Remove a hall from favorites
  /// 
  /// Parameters:
  /// - [id]: The favorite ID to remove
  @DELETE('api/v1/reviews/favorites/{id}/')
  Future<void> removeFavorite(@Path('id') String id);

  /// Toggle favorite status for a hall
  /// 
  /// If the hall is already in favorites, it will be removed.
  /// If not, it will be added.
  /// 
  /// Parameters:
  /// - [hallId]: The hall ID to toggle
  /// 
  /// Returns the updated favorite status and the favorite model (if added)
  Future<FavoriteToggleResult> toggleFavorite({
    required String hallId,
  });

  /// Get favorite details by ID
  @GET('api/v1/reviews/favorites/{id}/')
  Future<FavoriteModel> getFavoriteById(@Path('id') String id);
}

/// Result of toggling a favorite
class FavoriteToggleResult {
  final bool isFavorite;
  final FavoriteModel? favorite;

  FavoriteToggleResult({
    required this.isFavorite,
    this.favorite,
  });
}
