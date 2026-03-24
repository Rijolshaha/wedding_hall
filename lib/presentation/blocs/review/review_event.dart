import 'package:equatable/equatable.dart';

abstract class ReviewEvent extends Equatable {
  const ReviewEvent();

  @override
  List<Object?> get props => [];
}

class LoadReviews extends ReviewEvent {
  final int hallId;
  final int? page;

  const LoadReviews({
    required this.hallId,
    this.page = 1,
  });

  @override
  List<Object?> get props => [hallId, page];
}

class LoadMoreReviews extends ReviewEvent {
  const LoadMoreReviews();
}

class AddRating extends ReviewEvent {
  final int hallId;
  final int score;

  const AddRating({
    required this.hallId,
    required this.score,
  });

  @override
  List<Object?> get props => [hallId, score];
}

class AddComment extends ReviewEvent {
  final int hallId;
  final String text;
  final int? parentId;
  final int? rating;

  const AddComment({
    required this.hallId,
    required this.text,
    this.parentId,
    this.rating,
  });

  @override
  List<Object?> get props => [hallId, text, parentId, rating];
}

class UpdateComment extends ReviewEvent {
  final int commentId;
  final String text;

  const UpdateComment({
    required this.commentId,
    required this.text,
  });

  @override
  List<Object?> get props => [commentId, text];
}

class DeleteComment extends ReviewEvent {
  final int commentId;

  const DeleteComment(this.commentId);

  @override
  List<Object?> get props => [commentId];
}

class RefreshReviews extends ReviewEvent {
  final int hallId;

  const RefreshReviews(this.hallId);

  @override
  List<Object?> get props => [hallId];
}

class LikeComment extends ReviewEvent {
  final int commentId;

  const LikeComment(this.commentId);

  @override
  List<Object?> get props => [commentId];
}

class DislikeComment extends ReviewEvent {
  final int commentId;

  const DislikeComment(this.commentId);

  @override
  List<Object?> get props => [commentId];
}
