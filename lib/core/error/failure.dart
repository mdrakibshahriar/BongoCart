import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Server encountered an error']);
}

class AuthFailure extends Failure {
  const AuthFailure([
    super.message = 'Authentication failed. Please verify credentials.',
  ]);
}

class PaymentFailure extends Failure {
  const PaymentFailure([
    super.message = 'SSLCommerz payment authorization failed',
  ]);
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Failed to load local storage data']);
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Network connection unavailable']);
}
