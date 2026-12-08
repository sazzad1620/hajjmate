import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hajjmate/src/core/errors/app_message.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/features/alerts/domain/usecases/stop_alert_monitoring_use_case.dart';
import 'package:hajjmate/src/features/auth/domain/entities/login_params.dart';
import 'package:hajjmate/src/features/auth/domain/usecases/login_use_case.dart';
import 'package:hajjmate/src/features/auth/domain/usecases/sign_out_use_case.dart';
import 'package:hajjmate/src/features/auth/presentation/bloc/login_bloc.dart';
import 'package:hajjmate/src/features/auth/presentation/bloc/login_event.dart';
import 'package:hajjmate/src/features/auth/presentation/bloc/login_state.dart';
import 'package:hajjmate/src/features/auth/presentation/bloc/sign_out_bloc.dart';
import 'package:hajjmate/src/features/auth/presentation/bloc/sign_out_event.dart';
import 'package:hajjmate/src/features/auth/presentation/bloc/sign_out_state.dart';
import 'package:hajjmate/src/features/zones/domain/usecases/clear_geofences_use_case.dart';
import 'package:hajjmate/src/shared/models/no_params.dart';
import 'package:mocktail/mocktail.dart';

class MockLogin extends Mock implements LoginUseCase {}

class MockSignOut extends Mock implements SignOutUseCase {}

class MockClearGeofences extends Mock implements ClearGeofencesUseCase {}

class MockStopMonitoring extends Mock implements StopAlertMonitoringUseCase {}

void main() {
  test('LoginBloc reports why signing in failed', () async {
    final login = MockLogin();
    const params = LoginParams(email: 'a@b.com', password: 'secret1');
    when(() => login.execute(params)).thenAnswer(
      (_) async =>
          const Left(AuthFailure(message: AppMessage.wrongCredentials)),
    );
    final bloc = LoginBloc(login);

    final states = expectLater(
      bloc.stream,
      emitsInOrder([
        const LoginSubmitting(),
        const LoginFailure(AppMessage.wrongCredentials),
      ]),
    );
    bloc.add(const LoginSubmitted(params));

    await states;
    await bloc.close();
  });

  test('SignOutBloc stops background work before signing out', () async {
    final signOut = MockSignOut();
    final clear = MockClearGeofences();
    final stop = MockStopMonitoring();
    const none = NoParams();
    when(
      () => signOut.execute(none),
    ).thenAnswer((_) async => const Right(unit));
    when(() => clear.execute(none)).thenAnswer((_) async => const Right(unit));
    when(() => stop.execute(none)).thenAnswer((_) async => const Right(unit));
    final bloc = SignOutBloc(signOut, clear, stop);

    final done = expectLater(bloc.stream, emitsThrough(const SignOutSuccess()));
    bloc.add(const SignOutRequested());
    await done;

    verifyInOrder([
      () => clear.execute(none),
      () => stop.execute(none),
      () => signOut.execute(none),
    ]);
    await bloc.close();
  });
}
