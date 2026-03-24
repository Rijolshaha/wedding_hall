import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../models/rating_model.dart';
import '../../models/comment_model.dart';
import '../../models/paginated_response.dart';

part 'review_service.g.dart';

/// Review service interface for ratings and comments
@RestApi()
abstract class ReviewService {
  /// Factory constructor to create ReviewService with Dio client
  factory ReviewService(Dio dio, {String baseUrl}) = _ReviewService;

  // ==================== RATINGS ====================

  /// Get all ratings for a specific hall
  /// 
  /// Parameters:
  /// - [hallId]: The hall ID to get ratings for
  @GET('api/v1/reviews/ratings/')
  Future<List<RatingModel>> getRatings({
    @Query('hall') required String hallId,
  });

  /// Get rating details by ID
  @GET('api/v1/reviews/ratings/{id}/')
  Future<RatingModel> getRatingById(@Path('id') String id);

  /// Add a rating to a hall
  /// 
  /// Parameters:
  /// - [hallId]: The hall ID
  /// - [score]: Rating score (1-5)
  @POST('api/v1/reviews/ratings/')
  Future<RatingModel> addRating({
    @Field('hall') required String hallId,
    @Field('score') required int score,
  });

  /// Delete a rating (only by the user who created it)
  @DELETE('api/v1/reviews/ratings/{id}/')
  Future<void> deleteRating(@Path('id') String id);

  // ==================== COMMENTS ====================

  /// Get paginated list of comments for a hall
  /// 
  /// Parameters:
  /// - [hallId]: The hall ID to get comments for
  /// - [page]: Page number for pagination
  @GET('api/v1/reviews/comments/')
  Future<PaginatedResponse<CommentModel>> getComments({
    @Query('hall') required String hallId,
    @Query('page') int? page,
  });

  /// Get comment details by ID
  @GET('api/v1/reviews/comments/{id}/')
  Future<CommentModel> getCommentById(@Path('id') String id);

  /// Add a comment to a hall
  /// 
  /// Parameters:
  /// - [hallId]: The hall ID
  /// - [text]: Comment text
  /// - [parentId]: Optional parent comment ID for replies
  @POST('api/v1/reviews/comments/')
  Future<CommentModel> addComment({
    @Field('hall') required String hallId,
    @Field('text') required String text,
    @Field('parent') String? parentId,
  });

  /// Update a comment (only by the user who created it)
  @PATCH('api/v1/reviews/comments/{id}/')
  Future<CommentModel> updateComment({
    @Path('id') required String id,
    @Field('text') required String text,
  });

  /// Delete a comment (only by the user who created it or admin)
  @DELETE('api/v1/reviews/comments/{id}/')
  Future<void> deleteComment(@Path('id') String id);

  /// Get average rating for a hall
  /// 
  /// Returns the average score and total count
  @GET('api/v1/reviews/ratings/average/')
  Future<Map<String, dynamic>> getAverageRating({
    @Query('hall') required String hallId,
  });
}
