/// Custom exceptions for the application
/// Used to handle specific error scenarios in the data layer

/// Server exception - thrown when API returns an error
class ServerException implements Exception {
  final String message;
  final int? statusCode;

  ServerException({
    this.message = 'Server error occurred',
    this.statusCode,
  });

  @override
  String toString() => 'ServerException: $message (status: $statusCode)';
}

/// Network exception - thrown when there's no internet connection
class NetworkException implements Exception {
  final String message;

  NetworkException({
    this.message = 'No internet connection',
  });

  @override
  String toString() => 'NetworkException: $message';
}

/// Cache exception - thrown when local storage operations fail
class CacheException implements Exception {
  final String message;

  CacheException({
    this.message = 'Cache error occurred',
  });

  @override
  String toString() => 'CacheException: $message';
}

/// Auth exception - thrown when authentication fails
class AuthException implements Exception {
  final String message;
  final int? statusCode;

  AuthException({
    this.message = 'Authentication failed',
    this.statusCode,
  });

  @override
  String toString() => 'AuthException: $message (status: $statusCode)';
}

/// Validation exception - thrown when input validation fails
class ValidationException implements Exception {
  final String message;
  final Map<String, String>? fieldErrors;

  ValidationException({
    this.message = 'Validation failed',
    this.fieldErrors,
  });

  @override
  String toString() => 'ValidationException: $message';
}

/// Not found exception - thrown when resource is not found
class NotFoundException implements Exception {
  final String message;
  final int statusCode;

  NotFoundException({
    this.message = 'Resource not found',
    this.statusCode = 404,
  });

  @override
  String toString() => 'NotFoundException: $message';
}

/// Timeout exception - thrown when request times out
class TimeoutException implements Exception {
  final String message;

  TimeoutException({
    this.message = 'Request timed out',
  });

  @override
  String toString() => 'TimeoutException: $message';
}

/// Unknown exception - for unexpected errors
class UnknownException implements Exception {
  final String message;

  UnknownException({
    this.message = 'An unexpected error occurred',
  });

  @override
  String toString() => 'UnknownException: $message';
}
