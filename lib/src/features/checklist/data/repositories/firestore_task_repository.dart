import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
// dartz has its own Task.
import 'package:dartz/dartz.dart' hide Task;
import 'package:hajjmate/src/core/errors/error_handler.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/features/checklist/data/models/task_model.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/task.dart';
import 'package:hajjmate/src/features/checklist/domain/repositories/task_repository.dart';

class FirestoreTaskRepository implements TaskRepository {
  // Offline, a Firestore write never completes, so give up after a while.
  static const Duration _timeout = Duration(seconds: 10);

  static const Duration _offlineWait = Duration(seconds: 3);

  final FirebaseFirestore _firestore;
  final ErrorHandler _errorHandler;

  FirestoreTaskRepository(this._firestore, this._errorHandler);

  CollectionReference<Map<String, dynamic>> get _tasks =>
      _firestore.collection('tasks');

  @override
  Stream<Either<Failure, List<Task>>> watchTasks(String groupId) async* {
    try {
      final snapshots = _tasks.where('groupId', isEqualTo: groupId).snapshots();
      await for (final snapshot in snapshots) {
        // Sorted here, so the query needs no composite index.
        final docs = [...snapshot.docs]
          ..sort((a, b) => _createdAt(b).compareTo(_createdAt(a)));
        yield Right([
          for (final doc in docs)
            TaskModel.fromMap(id: doc.id, map: doc.data()).task,
        ]);
      }
    } catch (e) {
      yield Left(_errorHandler.handle(e));
    }
  }

  // The server time is still empty right after a local write.
  Timestamp _createdAt(QueryDocumentSnapshot<Map<String, dynamic>> doc) =>
      doc.data()['createdAt'] as Timestamp? ?? Timestamp.now();

  @override
  Future<Either<Failure, Unit>> createTask(Task task) => _write(
    () => _tasks.add({
      ...TaskModel(task).toMap(),
      'createdAt': FieldValue.serverTimestamp(),
    }),
  );

  @override
  Future<Either<Failure, Unit>> updateTask(Task task) => _write(
    () => _tasks.doc(task.id).update({
      'title': task.title,
      'updatedAt': FieldValue.serverTimestamp(),
    }),
  );

  @override
  Future<Either<Failure, Unit>> deleteTask(String taskId) =>
      _write(() => _tasks.doc(taskId).delete());

  @override
  Future<Either<Failure, Unit>> setDone({
    required String taskId,
    required String userId,
    required bool isDone,
  }) async {
    try {
      await _tasks
          .doc(taskId)
          .update({
            // Changes only this user's id, so Hajjis cannot undo each other.
            'doneBy': isDone
                ? FieldValue.arrayUnion([userId])
                : FieldValue.arrayRemove([userId]),
          })
          .timeout(_offlineWait);
      return const Right(unit);
    } on TimeoutException {
      // Offline: Firestore has saved it on the phone and will send it later.
      return const Right(unit);
    } catch (e) {
      return Left(_errorHandler.handle(e));
    }
  }

  Future<Either<Failure, Unit>> _write(Future<void> Function() action) async {
    try {
      await action().timeout(_timeout);
      return const Right(unit);
    } catch (e) {
      return Left(_errorHandler.handle(e));
    }
  }
}
