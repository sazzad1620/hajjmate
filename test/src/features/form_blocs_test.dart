import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hajjmate/src/core/errors/app_message.dart';
import 'package:hajjmate/src/features/auth/domain/usecases/get_current_user_use_case.dart';
import 'package:hajjmate/src/features/sos/domain/usecases/send_sos_use_case.dart';
import 'package:hajjmate/src/features/sos/presentation/bloc/sos_bloc.dart';
import 'package:hajjmate/src/features/sos/presentation/bloc/sos_event.dart';
import 'package:hajjmate/src/features/sos/presentation/bloc/sos_state.dart';
import 'package:hajjmate/src/features/tracking/domain/services/device_location_provider.dart';
import 'package:hajjmate/src/features/tracking/domain/services/location_sharing_service.dart';
import 'package:hajjmate/src/features/tracking/domain/usecases/get_sharing_status_use_case.dart';
import 'package:hajjmate/src/features/tracking/domain/usecases/start_location_sharing_use_case.dart';
import 'package:hajjmate/src/features/tracking/domain/usecases/stop_location_sharing_use_case.dart';
import 'package:hajjmate/src/features/tracking/presentation/bloc/location_sharing_bloc.dart';
import 'package:hajjmate/src/features/tracking/presentation/bloc/location_sharing_event.dart';
import 'package:hajjmate/src/features/tracking/presentation/bloc/location_sharing_state.dart';
import 'package:hajjmate/src/features/zones/domain/usecases/create_zone_use_case.dart';
import 'package:hajjmate/src/features/zones/domain/usecases/delete_zone_use_case.dart';
import 'package:hajjmate/src/features/zones/domain/usecases/update_zone_use_case.dart';
import 'package:hajjmate/src/features/zones/presentation/bloc/zone_form_bloc.dart';
import 'package:hajjmate/src/features/zones/presentation/bloc/zone_form_event.dart';
import 'package:hajjmate/src/features/zones/presentation/bloc/zone_form_state.dart';
import 'package:hajjmate/src/shared/models/no_params.dart';
import 'package:mocktail/mocktail.dart';

class MockGetUser extends Mock implements GetCurrentUserUseCase {}

class MockCreateZone extends Mock implements CreateZoneUseCase {}

class MockUpdateZone extends Mock implements UpdateZoneUseCase {}

class MockDeleteZone extends Mock implements DeleteZoneUseCase {}

class MockLocationProvider extends Mock implements DeviceLocationProvider {}

class MockSendSos extends Mock implements SendSosUseCase {}

class MockStartSharing extends Mock implements StartLocationSharingUseCase {}

class MockStopSharing extends Mock implements StopLocationSharingUseCase {}

class MockSharingStatus extends Mock implements GetSharingStatusUseCase {}

class MockSharingService extends Mock implements LocationSharingService {}

void main() {
  late MockGetUser getUser;

  setUp(() {
    getUser = MockGetUser();
    when(
      () => getUser.execute(const NoParams()),
    ).thenAnswer((_) async => const Right(null));
  });

  test('ZoneFormBloc asks for a point before saving a new zone', () async {
    final bloc = ZoneFormBloc(
      getUser,
      MockCreateZone(),
      MockUpdateZone(),
      MockDeleteZone(),
      MockLocationProvider(),
    );

    final failed = expectLater(
      bloc.stream,
      emits(
        const ZoneFormState(
          status: ZoneFormStatus.failure,
          message: AppMessage.tapToPlaceZone,
        ),
      ),
    );
    bloc.add(const ZoneSubmitted('Hotel'));

    await failed;
    await bloc.close();
  });

  test('SosBloc sends nothing when there is no user', () async {
    final sendSos = MockSendSos();
    final bloc = SosBloc(getUser, sendSos);

    final failed = expectLater(
      bloc.stream,
      emitsThrough(
        const SosState(
          status: SosStatus.failure,
          message: AppMessage.profileLoadFailed,
        ),
      ),
    );
    bloc.add(const SosConfirmed());
    await failed;

    verifyZeroInteractions(sendSos);
    await bloc.close();
  });

  test('LocationSharingBloc turns off when sharing is stopped', () async {
    final stop = MockStopSharing();
    final service = MockSharingService();
    when(() => service.lastSentAt).thenAnswer((_) => const Stream.empty());
    when(
      () => stop.execute(const NoParams()),
    ).thenAnswer((_) async => const Right(unit));
    final bloc = LocationSharingBloc(
      getUser,
      MockStartSharing(),
      stop,
      MockSharingStatus(),
      service,
    );

    final off = expectLater(
      bloc.stream,
      emits(const LocationSharingState(status: SharingStatus.off)),
    );
    bloc.add(const SharingStopRequested());
    await off;

    verify(() => stop.execute(const NoParams())).called(1);
    await bloc.close();
  });
}
