/// Base exception class for all custom exceptions
class AppException implements Exception {
  final String message;
  final String? code;
  
  AppException(this.message, [this.code]);
  
  @override
  String toString() => message;
}

/// Server-related exceptions
class ServerException extends AppException {
  ServerException([String message = 'Server error occurred']) 
      : super(message, 'SERVER_ERROR');
}

/// Network-related exceptions
class NetworkException extends AppException {
  NetworkException([String message = 'No internet connection']) 
      : super(message, 'NETWORK_ERROR');
}

/// Authentication exceptions
class AuthenticationException extends AppException {
  AuthenticationException([String message = 'Authentication failed']) 
      : super(message, 'AUTH_ERROR');
}

/// Validation exceptions
class ValidationException extends AppException {
  ValidationException([String message = 'Validation failed']) 
      : super(message, 'VALIDATION_ERROR');
}

/// Cache exceptions
class CacheException extends AppException {
  CacheException([String message = 'Cache error occurred']) 
      : super(message, 'CACHE_ERROR');
}

/// Location exceptions
class LocationException extends AppException {
  LocationException([String message = 'Location service error']) 
      : super(message, 'LOCATION_ERROR');
}

/// Payment exceptions
class PaymentException extends AppException {
  PaymentException([String message = 'Payment processing failed']) 
      : super(message, 'PAYMENT_ERROR');
}

/// Permission exceptions
class PermissionException extends AppException {
  PermissionException([String message = 'Permission denied']) 
      : super(message, 'PERMISSION_ERROR');
}
