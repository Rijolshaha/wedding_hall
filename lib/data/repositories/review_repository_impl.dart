import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../core/errors/failures.dart';
import '../../core/errors/error_mapper.dart';
import '../../domain/repositories/review_repository.dart';
import '../datasources/remote/review_service.dart';
import '../models/rating_model.dart';
import '../models/comment_model.dart';

/// Implementation of [ReviewRepository]
/// Handles ratings and comments for halls
class ReviewRepositoryImpl implements ReviewRepository {
  final ReviewService _reviewService;

  ReviewRepositoryImpl(this._reviewService);

  @override
  Future<Either<Failure, List<RatingModel>>> getRatings(int hallId) async {
    try {
      final result = await _reviewService.getRatings(hallId: hallId.toString());
      return Right(result);
    } on DioException catch (e) {
      return Left(ErrorMapper.mapDioException(e));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, RatingModel>> addRating(int hallId, int score) async {
    try {
      final result = await _reviewService.addRating(
        hallId: hallId.toString(),
        score: score,
      );
      return Right(result);
    } on DioException catch (e) {
      return Left(ErrorMapper.mapDioException(e));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CommentModel>>> getComments(int hallId) async {
    try {
      final result = await _reviewService.getComments(
        hallId: hallId.toString(),
        page: 1,
      );
      return Right(result.results);
    } on DioException catch (e) {
      return Left(ErrorMapper.mapDioException(e));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, CommentModel>> addComment(
    int hallId,
    String text, {
    int? parentId,
  }) async {
    try {
      final result = await _reviewService.addComment(
        hallId: hallId.toString(),
        text: text,
        parentId: parentId?.toString(),
      );
      return Right(result);
    } on DioException catch (e) {
      return Left(ErrorMapper.mapDioException(e));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteComment(int commentId) async {
    try {
      await _reviewService.deleteComment(commentId.toString());
      return const Right(null);
    } on DioException catch (e) {
      return Left(ErrorMapper.mapDioException(e));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }
}
