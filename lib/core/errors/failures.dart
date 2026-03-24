import 'package:equatable/equatable.dart';

/// Base failure class for handling errors in the application
/// All custom failures should extend this class
abstract class Failure extends Equatable {
  final String message;
  final int? statusCode;

  const Failure({
    required this.message,
    this.statusCode,
  });

  @override
  List<Object?> get props => [message, statusCode];
}

/// Server failure - occurs when API returns an error response
class ServerFailure extends Failure {
  const ServerFailure({
    super.message = 'Server error occurred',
    super.statusCode,
  });
}

/// Network failure - occurs when there's no internet connection
class NetworkFailure extends Failure {
  const NetworkFailure({
    super.message = 'No internet connection',
    super.statusCode,
  });
}

/// Cache failure - occurs when local storage operations fail
class CacheFailure extends Failure {
  const CacheFailure({
    super.message = 'Cache error occurred',
    super.statusCode,
  });
}

/// Authentication failure - occurs when auth token is invalid or expired
class AuthFailure extends Failure {
  const AuthFailure({
    super.message = 'Authentication failed',
    super.statusCode,
  });
}

/// Validation failure - occurs when input validation fails
class ValidationFailure extends Failure {
  final Map<String, String>? fieldErrors;

  const ValidationFailure({
    super.message = 'Validation failed',
    this.fieldErrors,
    super.statusCode,
  });

  @override
  List<Object?> get props => [message, statusCode, fieldErrors];
}

/// Not found failure - occurs when requested resource is not found
class NotFoundFailure extends Failure {
  const NotFoundFailure({
    super.message = 'Resource not found',
    super.statusCode = 404,
  });
}

/// Timeout failure - occurs when request takes too long
class TimeoutFailure extends Failure {
  const TimeoutFailure({
    super.message = 'Request timed out',
    super.statusCode,
  });
}

/// Unknown failure - for unexpected errors
class UnknownFailure extends Failure {
  const UnknownFailure({
    super.message = 'An unexpected error occurred',
    super.statusCode,
  });
}

/// Permission failure - occurs when user doesn't have required permissions
class PermissionFailure extends Failure {
  const PermissionFailure({
    super.message = 'Permission denied',
    super.statusCode = 403,
  });
}
