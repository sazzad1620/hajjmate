import 'package:hajjmate/src/core/errors/app_message.dart';
import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final AppMessage message;

  const Failure({required this.message});

  @override
  List<Object?> get props => [message];
}

class NetworkFailure extends Failure {
  const NetworkFailure({super.message = AppMessage.noInternet});
}

class AuthFailure extends Failure {
  const AuthFailure({super.message = AppMessage.authFailed});
}

class PermissionFailure extends Failure {
  const PermissionFailure({super.message = AppMessage.permissionDenied});
}

class ValidationFailure extends Failure {
  const ValidationFailure({super.message = AppMessage.invalidData});
}

class ServerFailure extends Failure {
  const ServerFailure({super.message = AppMessage.serverError});
}

class UnknownFailure extends Failure {
  const UnknownFailure({super.message = AppMessage.unknownError});
}
