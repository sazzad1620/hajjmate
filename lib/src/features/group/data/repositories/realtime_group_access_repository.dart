import 'package:dartz/dartz.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:hajjmate/src/core/errors/error_handler.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/features/group/domain/repositories/group_access_repository.dart';

class RealtimeGroupAccessRepository implements GroupAccessRepository {
  // The splash screen waits for this, so give up on a bad connection.
  static const Duration _timeout = Duration(seconds: 5);

  final FirebaseDatabase _database;
  final ErrorHandler _errorHandler;

  RealtimeGroupAccessRepository(this._database, this._errorHandler);

  @override
  Future<Either<Failure, bool>> hasAccess({
    required String groupId,
    required String userId,
  }) async {
    try {
      final snapshot = await _database
          .ref('members/$groupId/$userId')
          .get()
          .timeout(_timeout);
      return Right(snapshot.exists);
    } catch (e) {
      return Left(_errorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> grant({
    required String groupId,
    required String userId,
    required String joinCode,
    required bool isLeader,
  }) async {
    try {
      if (isLeader) await _saveSecret(groupId, userId, joinCode);
      await _database
          .ref('members/$groupId/$userId')
          .set({'code': joinCode})
          .timeout(_timeout);
      return const Right(unit);
    } catch (e) {
      return Left(_errorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> revoke({
    required String groupId,
    required String userId,
  }) async {
    try {
      // The location first: removing it needs the membership.
      await _database
          .ref('locations/$groupId/$userId')
          .remove()
          .timeout(_timeout);
      await _database
          .ref('members/$groupId/$userId')
          .remove()
          .timeout(_timeout);
      return const Right(unit);
    } catch (e) {
      return Left(_errorHandler.handle(e));
    }
  }

  Future<void> _saveSecret(String groupId, String leaderId, String code) async {
    try {
      await _database
          .ref('groupSecrets/$groupId')
          .set({'code': code, 'leaderId': leaderId})
          .timeout(_timeout);
    } on FirebaseException {
      // It can be written only once, so it is already there.
    }
  }
}
