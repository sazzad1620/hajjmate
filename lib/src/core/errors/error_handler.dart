import 'package:hajjmate/src/core/errors/app_message.dart';
import 'dart:async';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:hajjmate/src/core/errors/exceptions.dart';
import 'package:hajjmate/src/core/errors/failures.dart';

class ErrorHandler {
  Failure handle(Object error) {
    if (error is TimeoutException || error is SocketException) {
      return const NetworkFailure();
    }
    if (error is FirebaseAuthException) return _fromAuth(error);
    if (error is FirebaseException) return _fromFirebase(error);
    if (error is ProfileNotFoundException) {
      return const AuthFailure(message: AppMessage.profileNotFound);
    }
    return const UnknownFailure();
  }

  Failure _fromAuth(FirebaseAuthException error) {
    return switch (error.code) {
      'network-request-failed' => const NetworkFailure(),
      'invalid-email' => const AuthFailure(message: AppMessage.emailNotValid),
      'user-not-found' || 'wrong-password' || 'invalid-credential' =>
        const AuthFailure(message: AppMessage.wrongCredentials),
      'email-already-in-use' => const AuthFailure(
        message: AppMessage.emailInUse,
      ),
      'weak-password' => const AuthFailure(message: AppMessage.weakPassword),
      'user-disabled' => const AuthFailure(message: AppMessage.accountDisabled),
      'too-many-requests' => const AuthFailure(
        message: AppMessage.tooManyAttempts,
      ),
      _ => const AuthFailure(),
    };
  }

  Failure _fromFirebase(FirebaseException error) {
    return switch (error.code) {
      'unavailable' => const NetworkFailure(),
      'permission-denied' => const PermissionFailure(),
      _ => const ServerFailure(),
    };
  }
}
