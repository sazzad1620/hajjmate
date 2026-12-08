import 'package:hajjmate/src/core/errors/app_message.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hajjmate/src/features/auth/domain/usecases/get_current_user_use_case.dart';
import 'package:hajjmate/src/features/sos/domain/usecases/send_sos_use_case.dart';
import 'package:hajjmate/src/features/sos/presentation/bloc/sos_event.dart';
import 'package:hajjmate/src/features/sos/presentation/bloc/sos_state.dart';
import 'package:hajjmate/src/shared/models/no_params.dart';

class SosBloc extends Bloc<SosEvent, SosState> {
  final GetCurrentUserUseCase _getCurrentUser;
  final SendSosUseCase _sendSos;

  SosBloc(this._getCurrentUser, this._sendSos) : super(const SosState()) {
    on<SosConfirmed>(_onConfirmed);
  }

  Future<void> _onConfirmed(SosConfirmed event, Emitter<SosState> emit) async {
    if (state.status == SosStatus.sending) return;
    emit(const SosState(status: SosStatus.sending));

    final userResult = await _getCurrentUser.execute(const NoParams());
    final user = userResult.fold((_) => null, (user) => user);
    if (user == null) {
      emit(
        const SosState(
          status: SosStatus.failure,
          message: AppMessage.profileLoadFailed,
        ),
      );
      return;
    }

    final result = await _sendSos.execute(user);
    emit(
      result.fold(
        (failure) =>
            SosState(status: SosStatus.failure, message: failure.message),
        (_) => const SosState(status: SosStatus.sent),
      ),
    );
  }
}
