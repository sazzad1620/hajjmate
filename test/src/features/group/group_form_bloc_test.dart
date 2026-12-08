import 'package:hajjmate/src/features/group/domain/usecases/find_group_use_case.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hajjmate/src/core/errors/app_message.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/features/alerts/domain/usecases/stop_alert_monitoring_use_case.dart';
import 'package:hajjmate/src/features/auth/domain/entities/hajji.dart';
import 'package:hajjmate/src/features/group/domain/usecases/create_group_use_case.dart';
import 'package:hajjmate/src/features/group/domain/usecases/join_group_use_case.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/group_form_bloc.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/group_form_event.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/group_form_state.dart';
import 'package:hajjmate/src/features/tracking/domain/usecases/stop_location_sharing_use_case.dart';
import 'package:hajjmate/src/features/zones/domain/usecases/clear_geofences_use_case.dart';
import 'package:mocktail/mocktail.dart';

class MockCreate extends Mock implements CreateGroupUseCase {}

class MockJoin extends Mock implements JoinGroupUseCase {}

class MockFind extends Mock implements FindGroupUseCase {}

class MockStopSharing extends Mock implements StopLocationSharingUseCase {}

class MockStopMonitoring extends Mock implements StopAlertMonitoringUseCase {}

class MockClearGeofences extends Mock implements ClearGeofencesUseCase {}

void main() {
  test('a wrong code leaves the background work running', () async {
    const hajji = Hajji(
      id: 'u1',
      name: 'Rahim',
      phone: '01700000000',
      email: 'rahim@example.com',
      groupId: 'default',
    );
    final find = MockFind();
    final stopSharing = MockStopSharing();
    when(() => find.execute('ABC234')).thenAnswer(
      (_) async =>
          const Left(ValidationFailure(message: AppMessage.noGroupWithCode)),
    );
    final bloc = GroupFormBloc(
      MockCreate(),
      MockJoin(),
      find,
      stopSharing,
      MockStopMonitoring(),
      MockClearGeofences(),
    );

    final failed = expectLater(
      bloc.stream,
      emitsThrough(
        const GroupFormState(
          status: GroupFormStatus.failure,
          message: AppMessage.noGroupWithCode,
        ),
      ),
    );
    bloc.add(const GroupFormSubmitted(user: hajji, input: 'ABC234'));
    await failed;

    verifyZeroInteractions(stopSharing);
    await bloc.close();
  });
}
