import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hajjmate/src/features/auth/domain/usecases/get_current_user_use_case.dart';
import 'package:hajjmate/src/features/group/domain/usecases/ensure_group_access_use_case.dart';
import 'package:hajjmate/src/features/splash/presentation/bloc/splash_event.dart';
import 'package:hajjmate/src/features/splash/presentation/bloc/splash_state.dart';
import 'package:hajjmate/src/shared/models/no_params.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final GetCurrentUserUseCase _getCurrentUserUseCase;

  final EnsureGroupAccessUseCase _ensureGroupAccess;

  SplashBloc(this._getCurrentUserUseCase, this._ensureGroupAccess)
    : super(const SplashInitial()) {
    on<SplashStarted>(_onStarted);
  }

  Future<void> _onStarted(
    SplashStarted event,
    Emitter<SplashState> emit,
  ) async {
    final result = await _getCurrentUserUseCase.execute(const NoParams());
    // A failure here (for example no network) sends the user to sign in.
    final user = result.fold((_) => null, (user) => user);
    if (user == null) {
      emit(const SplashUnauthenticated());
      return;
    }
    // Repairs a join that lost the network halfway. A failure must not keep a
    // signed in user out, and the next start tries again.
    await _ensureGroupAccess.execute(user);
    emit(SplashAuthenticated(user));
  }
}
