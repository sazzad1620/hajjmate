import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hajjmate/src/features/auth/domain/entities/user.dart';
import 'package:hajjmate/src/features/auth/domain/usecases/get_current_user_use_case.dart';
import 'package:hajjmate/src/features/profile/presentation/bloc/profile_event.dart';
import 'package:hajjmate/src/shared/models/no_params.dart';

// The state is the signed in user, or null until it is loaded.
class ProfileBloc extends Bloc<ProfileEvent, User?> {
  final GetCurrentUserUseCase _getCurrentUser;

  ProfileBloc(this._getCurrentUser) : super(null) {
    on<ProfileStarted>((event, emit) async {
      final result = await _getCurrentUser.execute(const NoParams());
      result.fold((_) {}, emit.call);
    });
  }
}
