import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/features/auth/domain/entities/hajji.dart';
import 'package:hajjmate/src/features/auth/domain/entities/leader.dart';
import 'package:hajjmate/src/features/group/domain/entities/remove_member_params.dart';
import 'package:hajjmate/src/features/group/domain/repositories/group_access_repository.dart';
import 'package:hajjmate/src/features/group/domain/repositories/group_repository.dart';
import 'package:hajjmate/src/features/group/domain/usecases/leave_group_use_case.dart';
import 'package:hajjmate/src/features/group/domain/usecases/remove_member_use_case.dart';
import 'package:mocktail/mocktail.dart';

class MockGroups extends Mock implements GroupRepository {}

class MockAccess extends Mock implements GroupAccessRepository {}

void main() {
  late MockGroups groups;
  late MockAccess access;

  const leader = Leader(
    id: 'l1',
    name: 'Karim',
    phone: '01700000000',
    email: 'karim@example.com',
    groupId: 'g1',
  );
  const hajji = Hajji(
    id: 'u1',
    name: 'Rahim',
    phone: '01700000001',
    email: 'rahim@example.com',
    groupId: 'g1',
  );

  setUp(() {
    groups = MockGroups();
    access = MockAccess();
    when(
      () => access.revoke(groupId: 'g1', userId: 'u1'),
    ).thenAnswer((_) async => const Right(unit));
    when(
      () => groups.removeMember(userId: 'u1', groupId: 'g1'),
    ).thenAnswer((_) async => const Right(unit));
  });

  test('removing takes the access away and counts the Hajji out', () async {
    await RemoveMemberUseCase(
      groups,
      access,
    ).execute(const RemoveMemberParams(leader: leader, memberId: 'u1'));

    verifyInOrder([
      () => access.revoke(groupId: 'g1', userId: 'u1'),
      () => groups.removeMember(userId: 'u1', groupId: 'g1'),
    ]);
  });

  test('a Hajji stays counted when access cannot be removed', () async {
    when(
      () => access.revoke(groupId: 'g1', userId: 'u1'),
    ).thenAnswer((_) async => const Left(NetworkFailure()));

    final result = await LeaveGroupUseCase(groups, access).execute(hajji);

    expect(result.isLeft(), isTrue);
    verifyNever(() => groups.removeMember(userId: 'u1', groupId: 'g1'));
  });

  test('a leader cannot leave the group', () async {
    final result = await LeaveGroupUseCase(groups, access).execute(leader);

    expect(result.isLeft(), isTrue);
    verifyZeroInteractions(access);
  });
}
