import 'package:dio/dio.dart';
import '../errors/failures.dart';

/// Error mapper utility for converting Dio exceptions to Failures
class ErrorMapper {
  /// Map DioException to appropriate Failure
  static Failure mapDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        return const NetworkFailure(
          message: 'Internet bilan bog\'liq muammo. Internet aloqasini tekshiring.',
        );
      
      case DioExceptionType.badResponse:
        return _mapResponseStatus(e.response);
      
      case DioExceptionType.cancel:
        return const UnknownFailure(message: 'So\'rov bekor qilindi');
      
      case DioExceptionType.badCertificate:
        return const ServerFailure(message: 'Sertifikat xatosi');
      
      case DioExceptionType.unknown:
      default:
        if (e.error != null && e.error.toString().contains('SocketException')) {
          return const NetworkFailure(
            message: 'Internet bilan bog\'liq muammo. Internet aloqasini tekshiring.',
          );
        }
        return UnknownFailure(message: e.message ?? 'Noma\'lum xatolik yuz berdi');
    }
  }

  /// Map HTTP response status to appropriate Failure
  static Failure _mapResponseStatus(Response? response) {
    if (response == null) {
      return const UnknownFailure(message: 'Server javob bermadi');
    }

    final statusCode = response.statusCode ?? 0;
    final data = response.data;
    
    // Try to extract error message from response
    String message = _extractErrorMessage(data);

    switch (statusCode) {
      case 400:
        if (data is Map<String, dynamic>) {
          final errors = _extractFieldErrors(data);
          if (errors.isNotEmpty) {
            return ValidationFailure(
              message: message.isNotEmpty ? message : 'Validatsiya xatosi',
              fieldErrors: errors,
              statusCode: statusCode,
            );
          }
        }
        return ValidationFailure(
          message: message.isNotEmpty ? message : 'Noto\'g\'ri so\'rov',
          statusCode: statusCode,
        );
      
      case 401:
        return AuthFailure(
          message: message.isNotEmpty ? message : 'Avtorizatsiya xatosi. Iltimos, qayta kiring.',
          statusCode: statusCode,
        );
      
      case 403:
        return const PermissionFailure(
          message: 'Ruxsat yo\'qq. Bu amaliyotni bajarishga ruxsat yo\'q.',
        );
      
      case 404:
        return NotFoundFailure(
          message: message.isNotEmpty ? message : 'Resurs topilmadi',
        );
      
      case 500:
      case 502:
      case 503:
        return ServerFailure(
          message: message.isNotEmpty ? message : 'Server xatosi. Iltimos, keyinroq urinib ko\'ring.',
          statusCode: statusCode,
        );
      
      default:
        return ServerFailure(
          message: message.isNotEmpty ? message : 'Xatolik yuz berdi',
          statusCode: statusCode,
        );
    }
  }

  /// Extract error message from response data
  static String _extractErrorMessage(dynamic data) {
    if (data == null) return '';
    
    if (data is String) return data;
    
    if (data is Map<String, dynamic>) {
      // Try common error message fields
      if (data.containsKey('detail')) {
        return data['detail'].toString();
      }
      if (data.containsKey('message')) {
        return data['message'].toString();
      }
      if (data.containsKey('error')) {
        return data['error'].toString();
      }
      if (data.containsKey('non_field_errors')) {
        final errors = data['non_field_errors'];
        if (errors is List && errors.isNotEmpty) {
          return errors.first.toString();
        }
      }
      // Try to get first field error
      for (final entry in data.entries) {
        if (entry.value is List && (entry.value as List).isNotEmpty) {
          return '${entry.key}: ${(entry.value as List).first}';
        } else if (entry.value is String) {
          return '${entry.key}: ${entry.value}';
        }
      }
    }
    
    return '';
  }

  /// Extract field-specific errors from validation response
  static Map<String, String> _extractFieldErrors(Map<String, dynamic> data) {
    final errors = <String, String>{};
    
    for (final entry in data.entries) {
      if (entry.key == 'detail' || entry.key == 'message' || 
          entry.key == 'error' || entry.key == 'non_field_errors') {
        continue;
      }
      
      if (entry.value is List) {
        errors[entry.key] = (entry.value as List).map((e) => e.toString()).join(', ');
      } else if (entry.value is String) {
        errors[entry.key] = entry.value.toString();
      }
    }
    
    return errors;
  }
}
