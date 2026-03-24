import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../data/models/rating_model.dart';
import '../../data/models/comment_model.dart';

/// Review repository interface
/// Handles ratings and comments for halls
abstract class ReviewRepository {
  /// Get all ratings for a specific hall
  /// Returns list of [RatingModel] on success
  Future<Either<Failure, List<RatingModel>>> getRatings(int hallId);

  /// Add a rating to a hall
  /// 
  /// Parameters:
  /// - [hallId]: The hall ID
  /// - [score]: Rating score (1-5)
  /// 
  /// Returns [RatingModel] on success
  Future<Either<Failure, RatingModel>> addRating(int hallId, int score);

  /// Get all comments for a specific hall
  /// Returns list of [CommentModel] on success
  Future<Either<Failure, List<CommentModel>>> getComments(int hallId);

  /// Add a comment to a hall
  /// 
  /// Parameters:
  /// - [hallId]: The hall ID
  /// - [text]: Comment text content
  /// - [parentId]: Optional parent comment ID for replies
  /// 
  /// Returns [CommentModel] on success
  Future<Either<Failure, CommentModel>> addComment(
    int hallId,
    String text, {
    int? parentId,
  });

  /// Delete a comment
  /// Returns void on success
  Future<Either<Failure, void>> deleteComment(int commentId);
}
