import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import '../../../data/repositories/review_repository.dart';
import '../../../data/models/rating_model.dart';
import '../../../data/models/comment_model.dart';
import 'review_event.dart';
import 'review_state.dart';

class ReviewBloc extends Bloc<ReviewEvent, ReviewState> {
  final ReviewRepository _reviewRepository;

  static const int _pageSize = 20;

  // Store current hall ID for pagination
  int? _currentHallId;

  ReviewBloc({
    ReviewRepository? reviewRepository,
  })  : _reviewRepository = reviewRepository ?? GetIt.instance<ReviewRepository>(),
        super(const ReviewInitial()) {
    on<LoadReviews>(_onLoadReviews);
    on<LoadMoreReviews>(_onLoadMoreReviews);
    on<AddRating>(_onAddRating);
    on<AddComment>(_onAddComment);
    on<UpdateComment>(_onUpdateComment);
    on<DeleteComment>(_onDeleteComment);
    on<RefreshReviews>(_onRefreshReviews);
    on<LikeComment>(_onLikeComment);
    on<DislikeComment>(_onDislikeComment);
  }

  Future<void> _onLoadReviews(
    LoadReviews event,
    Emitter<ReviewState> emit,
  ) async {
    emit(const ReviewLoading());
    try {
      _currentHallId = event.hallId;

      final reviewsData = await _reviewRepository.getReviewsByHall(
        event.hallId,
        page: event.page ?? 1,
      );

      emit(ReviewsLoaded(
        hallId: event.hallId,
        ratings: (reviewsData['ratings'] as List?)?.cast<RatingModel>() ?? [],
        comments: (reviewsData['comments'] as List?)?.cast<CommentModel>() ?? [],
        hasMore: ((reviewsData['comments'] as List?)?.length ?? 0) >= _pageSize,
        currentPage: event.page ?? 1,
        averageRating: (reviewsData['averageRating'] as num?)?.toDouble() ?? 0.0,
        totalReviews: (reviewsData['totalReviews'] as int?) ?? 0,
      ));
    } catch (e) {
      emit(ReviewError(e.toString()));
    }
  }

  Future<void> _onLoadMoreReviews(
    LoadMoreReviews event,
    Emitter<ReviewState> emit,
  ) async {
    final currentState = state;
    if (currentState is! ReviewsLoaded || !currentState.hasMore) return;

    emit(ReviewsLoadingMore(
      hallId: currentState.hallId,
      ratings: currentState.ratings,
      comments: currentState.comments,
      averageRating: currentState.averageRating,
      totalReviews: currentState.totalReviews,
    ));

    try {
      final nextPage = currentState.currentPage + 1;
      final reviewsData = await _reviewRepository.getReviewsByHall(
        currentState.hallId,
        page: nextPage,
      );

      emit(ReviewsLoaded(
        hallId: currentState.hallId,
        ratings: currentState.ratings,
        comments: [...currentState.comments, ...(reviewsData['comments'] as List?)?.cast<CommentModel>() ?? []],
        hasMore: ((reviewsData['comments'] as List?)?.length ?? 0) >= _pageSize,
        currentPage: nextPage,
        averageRating: currentState.averageRating,
        totalReviews: currentState.totalReviews,
      ));
    } catch (e) {
      emit(currentState);
    }
  }

  Future<void> _onAddRating(
    AddRating event,
    Emitter<ReviewState> emit,
  ) async {
    emit(const ReviewLoading());
    try {
      final rating = await _reviewRepository.addRating(
        hallId: event.hallId,
        score: event.score,
      );

      emit(ReviewAdded(hallId: event.hallId, rating: rating));

      // Reload reviews after adding rating
      add(LoadReviews(hallId: event.hallId));
    } catch (e) {
      emit(ReviewError(e.toString()));
    }
  }

  Future<void> _onAddComment(
    AddComment event,
    Emitter<ReviewState> emit,
  ) async {
    emit(const ReviewLoading());
    try {
      final comment = await _reviewRepository.addComment(
        hallId: event.hallId,
        text: event.text,
        parentId: event.parentId,
        rating: event.rating,
      );

      emit(ReviewAdded(hallId: event.hallId, comment: comment));

      // Reload reviews after adding comment
      add(LoadReviews(hallId: event.hallId));
    } catch (e) {
      emit(ReviewError(e.toString()));
    }
  }

  Future<void> _onUpdateComment(
    UpdateComment event,
    Emitter<ReviewState> emit,
  ) async {
    try {
      final comment = await _reviewRepository.updateComment(
        commentId: event.commentId,
        text: event.text,
      );

      emit(CommentUpdated(comment));

      // Update local state
      final currentState = state;
      if (currentState is ReviewsLoaded) {
        final updatedComments = currentState.comments.map((c) {
          if (c.id == event.commentId) {
            return comment;
          }
          return c;
        }).toList();

        emit(currentState.copyWith(comments: updatedComments));
      }
    } catch (e) {
      emit(ReviewError(e.toString()));
    }
  }

  Future<void> _onDeleteComment(
    DeleteComment event,
    Emitter<ReviewState> emit,
  ) async {
    try {
      await _reviewRepository.deleteComment(event.commentId);

      emit(CommentDeleted(event.commentId));

      // Update local state
      final currentState = state;
      if (currentState is ReviewsLoaded) {
        emit(currentState.copyWith(
          comments: currentState.comments
              .where((c) => c.id != event.commentId)
              .toList(),
        ));
      }
    } catch (e) {
      emit(ReviewError(e.toString()));
    }
  }

  Future<void> _onRefreshReviews(
    RefreshReviews event,
    Emitter<ReviewState> emit,
  ) async {
    try {
      final reviewsData = await _reviewRepository.getReviewsByHall(
        event.hallId,
        page: 1,
      );

      emit(ReviewsLoaded(
        hallId: event.hallId,
        ratings: (reviewsData['ratings'] as List?)?.cast<RatingModel>() ?? [],
        comments: (reviewsData['comments'] as List?)?.cast<CommentModel>() ?? [],
        hasMore: ((reviewsData['comments'] as List?)?.length ?? 0) >= _pageSize,
        currentPage: 1,
        averageRating: (reviewsData['averageRating'] as num?)?.toDouble() ?? 0.0,
        totalReviews: (reviewsData['totalReviews'] as int?) ?? 0,
      ));
    } catch (e) {
      emit(ReviewError(e.toString()));
    }
  }

  Future<void> _onLikeComment(
    LikeComment event,
    Emitter<ReviewState> emit,
  ) async {
    try {
      await _reviewRepository.likeComment(event.commentId);

      emit(CommentLiked(event.commentId));

      // Update local state
      final currentState = state;
      if (currentState is ReviewsLoaded) {
        final updatedComments = currentState.comments.map((c) {
          if (c.id == event.commentId) {
            return c.copyWith(
              likes: c.likes + 1,
              isLiked: true,
              isDisliked: false,
            );
          }
          return c;
        }).toList();

        emit(currentState.copyWith(comments: updatedComments));
      }
    } catch (e) {
      emit(ReviewError(e.toString()));
    }
  }

  Future<void> _onDislikeComment(
    DislikeComment event,
    Emitter<ReviewState> emit,
  ) async {
    try {
      await _reviewRepository.dislikeComment(event.commentId);

      emit(CommentDisliked(event.commentId));

      // Update local state
      final currentState = state;
      if (currentState is ReviewsLoaded) {
        final updatedComments = currentState.comments.map((c) {
          if (c.id == event.commentId) {
            return c.copyWith(
              dislikes: c.dislikes + 1,
              isLiked: false,
              isDisliked: true,
            );
          }
          return c;
        }).toList();

        emit(currentState.copyWith(comments: updatedComments));
      }
    } catch (e) {
      emit(ReviewError(e.toString()));
    }
  }
}
