import '../../data/models/rating_model.dart';
import '../../data/models/comment_model.dart';

/// Simple review repository interface for BLoC layer
abstract class ReviewRepository {
  Future<Map<String, dynamic>> getReviewsByHall(int hallId, {int page = 1});
  Future<RatingModel> addRating({required int hallId, required int score});
  Future<CommentModel> addComment({
    required int hallId,
    required String text,
    int? parentId,
    int? rating,
  });
  Future<CommentModel> updateComment({required int commentId, required String text});
  Future<void> deleteComment(int commentId);
  Future<void> likeComment(int commentId);
  Future<void> dislikeComment(int commentId);
}
