import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../core/errors/failures.dart';
import '../../core/errors/error_mapper.dart';
import '../../domain/repositories/notification_repository.dart';
import '../datasources/remote/notification_service.dart';
import '../models/notification_model.dart';
import '../models/paginated_response.dart';

/// Implementation of [NotificationRepository]
/// Handles user notifications operations
class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationService _notificationService;

  NotificationRepositoryImpl(this._notificationService);

  @override
  Future<Either<Failure, PaginatedResponse<NotificationModel>>> getNotifications({
    int page = 1,
  }) async {
    try {
      final result = await _notificationService.getNotifications(page: page);
      return Right(result);
    } on DioException catch (e) {
      return Left(ErrorMapper.mapDioException(e));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> markAsRead(int id) async {
    try {
      await _notificationService.markAsRead(id.toString());
      return const Right(null);
    } on DioException catch (e) {
      return Left(ErrorMapper.mapDioException(e));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> markAllAsRead() async {
    try {
      await _notificationService.markAllAsRead();
      return const Right(null);
    } on DioException catch (e) {
      return Left(ErrorMapper.mapDioException(e));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> getUnreadCount() async {
    try {
      final result = await _notificationService.getUnreadCount();
      return Right(result);
    } on DioException catch (e) {
      return Left(ErrorMapper.mapDioException(e));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }
}
