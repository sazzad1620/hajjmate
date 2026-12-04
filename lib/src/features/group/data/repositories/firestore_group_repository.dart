import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:hajjmate/src/core/errors/error_handler.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/features/auth/domain/entities/role.dart';
import 'package:hajjmate/src/features/group/data/models/group_model.dart';
import 'package:hajjmate/src/features/group/domain/entities/group.dart';
import 'package:hajjmate/src/features/group/domain/entities/group_member.dart';
import 'package:hajjmate/src/features/group/domain/repositories/group_repository.dart';

class FirestoreGroupRepository implements GroupRepository {
  // Offline, a Firestore write never completes, so give up after a while.
  static const Duration _timeout = Duration(seconds: 10);

  final FirebaseFirestore _firestore;
  final ErrorHandler _errorHandler;

  FirestoreGroupRepository(this._firestore, this._errorHandler);

  CollectionReference<Map<String, dynamic>> get _groups =>
      _firestore.collection('groups');

  CollectionReference<Map<String, dynamic>> get _codes =>
      _firestore.collection('joinCodes');

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection('users');

  Query<Map<String, dynamic>> _hajjisOf(String groupId) => _users
      .where('groupId', isEqualTo: groupId)
      .where('role', isEqualTo: Role.hajji.name);

  @override
  Future<Either<Failure, bool>> createGroup(Group group) async {
    try {
      final codeDoc = _codes.doc(group.joinCode);
      final groupDoc = _groups.doc();
      // One transaction, so two groups can never get the same code.
      final created = await _firestore
          .runTransaction((transaction) async {
            if ((await transaction.get(codeDoc)).exists) return false;
            transaction
              ..set(codeDoc, {'groupId': groupDoc.id})
              ..set(groupDoc, {
                ...GroupModel(group).toMap(),
                'createdAt': FieldValue.serverTimestamp(),
              })
              ..update(_users.doc(group.leaderId), {'groupId': groupDoc.id});
            return true;
          })
          .timeout(_timeout);
      return Right(created);
    } catch (e) {
      return Left(_errorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, Group>> getGroup(String groupId) async {
    try {
      final snapshot = await _groups.doc(groupId).get().timeout(_timeout);
      final data = snapshot.data();
      if (data == null) {
        return const Left(ServerFailure(message: 'Your group was not found.'));
      }
      return Right(GroupModel.fromMap(id: snapshot.id, map: data).group);
    } catch (e) {
      return Left(_errorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, Group?>> findByCode(String code) async {
    // A document id cannot be empty or contain a slash.
    if (code.isEmpty || code.contains('/')) return const Right(null);
    try {
      final entry = await _codes.doc(code).get().timeout(_timeout);
      final groupId = entry.data()?['groupId'] as String?;
      if (groupId == null) return const Right(null);
      return getGroup(groupId);
    } catch (e) {
      return Left(_errorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, int>> countMembers(String groupId) async {
    try {
      final snapshot = await _hajjisOf(groupId).count().get().timeout(_timeout);
      return Right(snapshot.count ?? 0);
    } catch (e) {
      return Left(_errorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> addMember({
    required String userId,
    required String groupId,
  }) async {
    try {
      await _users.doc(userId).update({'groupId': groupId}).timeout(_timeout);
      return const Right(unit);
    } catch (e) {
      return Left(_errorHandler.handle(e));
    }
  }

  @override
  Stream<Either<Failure, List<GroupMember>>> watchMembers(
    String groupId,
  ) async* {
    try {
      await for (final snapshot in _hajjisOf(groupId).snapshots()) {
        final members = [
          for (final doc in snapshot.docs)
            GroupMember(id: doc.id, name: doc.data()['name'] as String),
        ]..sort((a, b) => a.name.compareTo(b.name));
        yield Right(members);
      }
    } catch (e) {
      yield Left(_errorHandler.handle(e));
    }
  }
}
