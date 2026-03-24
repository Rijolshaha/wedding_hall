import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Base URL for the API
const String kBaseUrl = 'https://farganawedding.pythonanywhere.com/';

/// Connection timeout in seconds
const int kConnectionTimeout = 30;

/// Receive timeout in seconds
const int kReceiveTimeout = 30;

/// Send timeout in seconds
const int kSendTimeout = 30;

/// Maximum retry attempts
const int kMaxRetries = 3;

/// Retry delay in seconds
const int kRetryDelay = 1;

/// Dio client configuration for API communication
/// Handles HTTP requests with interceptors for auth, logging, error handling, and retry
class DioClient {
  late final Dio _dio;

  /// Token storage for auth interceptor
  String? _accessToken;
  String? _refreshToken;

  DioClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: kBaseUrl,
        connectTimeout: const Duration(seconds: kConnectionTimeout),
        receiveTimeout: const Duration(seconds: kReceiveTimeout),
        sendTimeout: const Duration(seconds: kSendTimeout),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    _setupInterceptors();
  }

  Dio get dio => _dio;

  /// Get access token
  String? get accessToken => _accessToken;

  /// Set access token
  set accessToken(String? token) {
    _accessToken = token;
    _updateAuthHeader();
  }

  /// Get refresh token
  String? get refreshToken => _refreshToken;

  /// Set refresh token
  set refreshToken(String? token) {
    _refreshToken = token;
  }

  /// Update authorization header
  void _updateAuthHeader() {
    if (_accessToken != null && _accessToken!.isNotEmpty) {
      _dio.options.headers['Authorization'] = 'Bearer $_accessToken';
    } else {
      _dio.options.headers.remove('Authorization');
    }
  }

  void _setupInterceptors() {
    _dio.interceptors.addAll([
      _LoggingInterceptor(),
      _AuthInterceptor(this),
      _ErrorInterceptor(),
      _RetryInterceptor(this),
    ]);
  }

  /// Set authentication tokens
  void setAuthTokens({String? accessToken, String? refreshToken}) {
    _accessToken = accessToken;
    _refreshToken = refreshToken;
    _updateAuthHeader();
  }

  /// Clear authentication tokens
  void clearAuthTokens() {
    _accessToken = null;
    _refreshToken = null;
    _updateAuthHeader();
  }

  /// Check if user is authenticated
  bool get isAuthenticated => _accessToken != null && _accessToken!.isNotEmpty;
}

/// Logging interceptor for debugging API requests and responses
class _LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      print('🌐 REQUEST[${options.method}] => PATH: ${options.path}');
      print('Headers: ${options.headers}');
      if (options.data != null) {
        print('Data: ${options.data}');
      }
      if (options.queryParameters.isNotEmpty) {
        print('Query Parameters: ${options.queryParameters}');
      }
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      print(
          '✅ RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}');
      if (response.data != null) {
        print('Response Data: ${response.data}');
      }
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      print('❌ ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}');
      print('Error Type: ${err.type}');
      print('Error message: ${err.message}');
      if (err.response?.data != null) {
        print('Error Response: ${err.response?.data}');
      }
    }
    handler.next(err);
  }
}

/// Auth interceptor for adding JWT tokens to requests
class _AuthInterceptor extends Interceptor {
  final DioClient _client;

  _AuthInterceptor(this._client);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Skip auth for public endpoints
    final publicEndpoints = [
      '/api/token/',
      '/api/v1/accounts/login/',
      '/api/v1/accounts/register/',
    ];

    final isPublicEndpoint = publicEndpoints.any(
      (endpoint) => options.path.contains(endpoint),
    );

    if (!isPublicEndpoint) {
      final token = _client.accessToken;
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Handle 401 Unauthorized - token expired
    if (err.response?.statusCode == 401) {
      // TODO: Implement token refresh logic
      // This could emit an event to trigger token refresh in the app
      if (kDebugMode) {
        print('🔄 Token expired, needs refresh');
      }
    }
    handler.next(err);
  }
}

/// Error handling interceptor for common HTTP errors
class _ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    String message;
    int? statusCode = err.response?.statusCode;

    switch (err.type) {
      case DioExceptionType.connectionTimeout:
        message = 'Connection timeout. Please check your internet connection.';
        break;
      case DioExceptionType.sendTimeout:
        message = 'Send timeout. Please try again.';
        break;
      case DioExceptionType.receiveTimeout:
        message = 'Receive timeout. Please try again.';
        break;
      case DioExceptionType.badCertificate:
        message = 'Invalid SSL certificate.';
        break;
      case DioExceptionType.badResponse:
        message = _handleBadResponse(err.response);
        break;
      case DioExceptionType.cancel:
        message = 'Request was cancelled.';
        break;
      case DioExceptionType.connectionError:
        message = 'Connection error. Please check your internet connection.';
        break;
      case DioExceptionType.unknown:
      default:
        if (err.error is SocketException) {
          message = 'No internet connection.';
        } else {
          message = err.message ?? 'An unexpected error occurred.';
        }
    }

    // Create a custom exception with the error message
    final apiException = ApiException(
      message: message,
      statusCode: statusCode,
      originalError: err,
    );

    handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        error: apiException,
        type: err.type,
        response: err.response,
      ),
    );
  }

  String _handleBadResponse(Response? response) {
    if (response == null) return 'No response from server.';

    final statusCode = response.statusCode;
    final data = response.data;

    String errorMessage = 'Server error occurred.';

    // Try to extract error message from response
    if (data is Map<String, dynamic>) {
      if (data.containsKey('detail')) {
        errorMessage = data['detail'].toString();
      } else if (data.containsKey('message')) {
        errorMessage = data['message'].toString();
      } else if (data.containsKey('error')) {
        errorMessage = data['error'].toString();
      } else {
        // Try to get first error from validation errors
        final errors = data.entries
            .where((e) => e.value is List && (e.value as List).isNotEmpty)
            .map((e) => '${e.key}: ${(e.value as List).first}')
            .toList();
        if (errors.isNotEmpty) {
          errorMessage = errors.join(', ');
        }
      }
    }

    // Customize message based on status code
    switch (statusCode) {
      case 400:
        return 'Bad request: $errorMessage';
      case 401:
        return 'Unauthorized. Please login again.';
      case 403:
        return 'Forbidden. You do not have permission.';
      case 404:
        return 'Resource not found.';
      case 405:
        return 'Method not allowed.';
      case 409:
        return 'Conflict: $errorMessage';
      case 422:
        return 'Validation error: $errorMessage';
      case 429:
        return 'Too many requests. Please try again later.';
      case 500:
        return 'Server error. Please try again later.';
      case 502:
        return 'Bad gateway. Please try again later.';
      case 503:
        return 'Service unavailable. Please try again later.';
      default:
        return errorMessage;
    }
  }
}

/// Retry interceptor for handling failed requests
class _RetryInterceptor extends Interceptor {
  final DioClient _client;
  final int _maxRetries;
  final int _retryDelay;

  _RetryInterceptor(
    this._client, {
    int? maxRetries,
    int? retryDelay,
  })  : _maxRetries = maxRetries ?? kMaxRetries,
        _retryDelay = retryDelay ?? kRetryDelay;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Only retry on specific error types
    final shouldRetry = _shouldRetry(err);
    
    if (!shouldRetry) {
      return handler.next(err);
    }

    final retryCount = err.requestOptions.extra['retryCount'] ?? 0;

    if (retryCount >= _maxRetries) {
      if (kDebugMode) {
        print('Max retries ($_maxRetries) reached for: ${err.requestOptions.path}');
      }
      return handler.next(err);
    }

    // Update retry count
    err.requestOptions.extra['retryCount'] = retryCount + 1;

    if (kDebugMode) {
      print('Retrying request (${retryCount + 1}/$_maxRetries): ${err.requestOptions.path}');
    }

    // Wait before retrying
    await Future.delayed(Duration(seconds: _retryDelay * (retryCount + 1)));

    try {
      // Retry the request
      final response = await _client.dio.fetch(err.requestOptions);
      return handler.resolve(response);
    } catch (e) {
      if (e is DioException) {
        return handler.next(e);
      }
      return handler.next(err);
    }
  }

  bool _shouldRetry(DioException err) {
    // Retry on connection errors and timeouts
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        return true;
      case DioExceptionType.badResponse:
        // Retry on specific status codes
        final statusCode = err.response?.statusCode;
        if (statusCode == 408 ||
            statusCode == 429 ||
            (statusCode != null && statusCode >= 500)) {
          return true;
        }
        return false;
      default:
        return false;
    }
  }
}

/// Custom API exception
class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final DioException? originalError;

  ApiException({
    required this.message,
    this.statusCode,
    this.originalError,
  });

  @override
  String toString() => 'ApiException: $message (status: $statusCode)';
}

/// API Response wrapper for consistent response handling
class ApiResponse<T> {
  final T? data;
  final String? message;
  final int? statusCode;
  final bool isSuccess;

  ApiResponse({
    this.data,
    this.message,
    this.statusCode,
    this.isSuccess = true,
  });

  factory ApiResponse.success(T data, {String? message, int? statusCode}) {
    return ApiResponse(
      data: data,
      message: message,
      statusCode: statusCode ?? 200,
      isSuccess: true,
    );
  }

  factory ApiResponse.error(String message, {int? statusCode}) {
    return ApiResponse(
      message: message,
      statusCode: statusCode,
      isSuccess: false,
    );
  }
}

/// Extension for handling Dio response
extension DioResponseExtension on Response {
  bool get isSuccess => statusCode != null && statusCode! >= 200 && statusCode! < 300;
  bool get isClientError => statusCode != null && statusCode! >= 400 && statusCode! < 500;
  bool get isServerError => statusCode != null && statusCode! >= 500;
}
