import 'package:equatable/equatable.dart';
import '../../../data/models/rating_model.dart';
import '../../../data/models/comment_model.dart';

abstract class ReviewState extends Equatable {
  const ReviewState();

  @override
  List<Object?> get props => [];
}

class ReviewInitial extends ReviewState {
  const ReviewInitial();
}

class ReviewLoading extends ReviewState {
  const ReviewLoading();
}

class ReviewsLoaded extends ReviewState {
  final int hallId;
  final List<RatingModel> ratings;
  final List<CommentModel> comments;
  final bool hasMore;
  final int currentPage;
  final double averageRating;
  final int totalReviews;

  const ReviewsLoaded({
    required this.hallId,
    required this.ratings,
    required this.comments,
    this.hasMore = true,
    this.currentPage = 1,
    this.averageRating = 0.0,
    this.totalReviews = 0,
  });

  @override
  List<Object?> get props => [
        hallId,
        ratings,
        comments,
        hasMore,
        currentPage,
        averageRating,
        totalReviews,
      ];

  ReviewsLoaded copyWith({
    int? hallId,
    List<RatingModel>? ratings,
    List<CommentModel>? comments,
    bool? hasMore,
    int? currentPage,
    double? averageRating,
    int? totalReviews,
  }) {
    return ReviewsLoaded(
      hallId: hallId ?? this.hallId,
      ratings: ratings ?? this.ratings,
      comments: comments ?? this.comments,
      hasMore: hasMore ?? this.hasMore,
      currentPage: currentPage ?? this.currentPage,
      averageRating: averageRating ?? this.averageRating,
      totalReviews: totalReviews ?? this.totalReviews,
    );
  }
}

class ReviewsLoadingMore extends ReviewState {
  final int hallId;
  final List<RatingModel> ratings;
  final List<CommentModel> comments;
  final double averageRating;
  final int totalReviews;

  const ReviewsLoadingMore({
    required this.hallId,
    required this.ratings,
    required this.comments,
    required this.averageRating,
    required this.totalReviews,
  });

  @override
  List<Object?> get props => [hallId, ratings, comments, averageRating, totalReviews];
}

class ReviewAdded extends ReviewState {
  final int hallId;
  final RatingModel? rating;
  final CommentModel? comment;

  const ReviewAdded({
    required this.hallId,
    this.rating,
    this.comment,
  });

  @override
  List<Object?> get props => [hallId, rating, comment];
}

class CommentUpdated extends ReviewState {
  final CommentModel comment;

  const CommentUpdated(this.comment);

  @override
  List<Object?> get props => [comment];
}

class CommentDeleted extends ReviewState {
  final int commentId;

  const CommentDeleted(this.commentId);

  @override
  List<Object?> get props => [commentId];
}

class CommentLiked extends ReviewState {
  final int commentId;

  const CommentLiked(this.commentId);

  @override
  List<Object?> get props => [commentId];
}

class CommentDisliked extends ReviewState {
  final int commentId;

  const CommentDisliked(this.commentId);

  @override
  List<Object?> get props => [commentId];
}

class ReviewError extends ReviewState {
  final String message;

  const ReviewError(this.message);

  @override
  List<Object?> get props => [message];
}
