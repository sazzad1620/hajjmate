import 'dart:ui';

import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:hajjmate/src/l10n/alert_summary.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hajjmate/src/features/alerts/domain/entities/alert.dart';
import 'package:hajjmate/src/features/alerts/domain/entities/alert_type.dart';
import 'package:hajjmate/src/features/alerts/domain/repositories/alert_repository.dart';
import 'package:hajjmate/src/features/auth/domain/entities/hajji.dart';
import 'package:hajjmate/src/features/sos/domain/usecases/send_sos_use_case.dart';
import 'package:hajjmate/src/features/tracking/domain/services/device_location_provider.dart';
import 'package:hajjmate/src/shared/models/coordinates.dart';
import 'package:mocktail/mocktail.dart';

class MockLocationProvider extends Mock implements DeviceLocationProvider {}

class MockAlertRepository extends Mock implements AlertRepository {}

class FakeAlert extends Fake implements Alert {}

void main() {
  late MockLocationProvider location;
  late MockAlertRepository alerts;
  late SendSosUseCase useCase;

  const position = Coordinates(latitude: 21.4225, longitude: 39.8262);
  const hajji = Hajji(
    id: 'u1',
    name: 'Rahim',
    phone: '01700000000',
    email: 'rahim@example.com',
    groupId: 'g1',
  );

  setUpAll(() => registerFallbackValue(FakeAlert()));

  setUp(() {
    location = MockLocationProvider();
    alerts = MockAlertRepository();
    useCase = SendSosUseCase(location, alerts);
    when(() => location.currentPosition()).thenAnswer((_) async => position);
    when(
      () => alerts.publish(any()),
    ).thenAnswer((_) async => const Right(unit));
  });

  test('publishes an SOS with the current position', () async {
    when(() => location.requestPermissions()).thenAnswer((_) async => true);

    await useCase.execute(hajji);

    final alert =
        verify(() => alerts.publish(captureAny())).captured.single as Alert;
    expect(alert.type, AlertType.sos);
    expect(alert.position, position);
    expect(
      alert.localizedSummary(lookupAppLocalizations(const Locale('en'))),
      'Rahim needs help',
    );
  });

  test('sends nothing without location permission', () async {
    when(() => location.requestPermissions()).thenAnswer((_) async => false);

    final result = await useCase.execute(hajji);

    expect(result.isLeft(), isTrue);
    verifyNever(() => alerts.publish(any()));
  });
}
