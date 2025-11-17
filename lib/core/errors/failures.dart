import 'package:equatable/equatable.dart';

/// Base failure class
abstract class Failure extends Equatable {
  final String message;
  final String? code;
  
  const Failure(this.message, [this.code]);
  
  @override
  List<Object?> get props => [message, code];
}

/// Server failure
class ServerFailure extends Failure {
  const ServerFailure([String message = 'Server error occurred']) 
      : super(message, 'SERVER_FAILURE');
}

/// Network failure
class NetworkFailure extends Failure {
  const NetworkFailure([String message = 'No internet connection']) 
      : super(message, 'NETWORK_FAILURE');
}

/// Authentication failure
class AuthFailure extends Failure {
  const AuthFailure([String message = 'Authentication failed']) 
      : super(message, 'AUTH_FAILURE');
}

/// Validation failure
class ValidationFailure extends Failure {
  const ValidationFailure([String message = 'Validation failed']) 
      : super(message, 'VALIDATION_FAILURE');
}

/// Cache failure
class CacheFailure extends Failure {
  const CacheFailure([String message = 'Cache error occurred']) 
      : super(message, 'CACHE_FAILURE');
}

/// Location failure
class LocationFailure extends Failure {
  const LocationFailure([String message = 'Location service error']) 
      : super(message, 'LOCATION_FAILURE');
}

/// Payment failure
class PaymentFailure extends Failure {
  const PaymentFailure([String message = 'Payment processing failed']) 
      : super(message, 'PAYMENT_FAILURE');
}

/// Permission failure
class PermissionFailure extends Failure {
  const PermissionFailure([String message = 'Permission denied']) 
      : super(message, 'PERMISSION_FAILURE');
}
