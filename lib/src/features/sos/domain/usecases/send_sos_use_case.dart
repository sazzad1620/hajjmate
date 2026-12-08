import 'package:dartz/dartz.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/core/interfaces/use_case.dart';
import 'package:hajjmate/src/features/alerts/domain/entities/alert.dart';
import 'package:hajjmate/src/features/alerts/domain/entities/alert_type.dart';
import 'package:hajjmate/src/features/alerts/domain/repositories/alert_repository.dart';
import 'package:hajjmate/src/features/auth/domain/entities/user.dart';
import 'package:hajjmate/src/features/tracking/domain/services/device_location_provider.dart';
import 'package:hajjmate/src/shared/models/coordinates.dart';

class SendSosUseCase implements UseCase<User, Unit> {
  static const Duration _positionTimeout = Duration(seconds: 15);

  final DeviceLocationProvider _locationProvider;
  final AlertRepository _alertRepository;

  SendSosUseCase(this._locationProvider, this._alertRepository);

  @override
  Future<Either<Failure, Unit>> execute(User user) async {
    if (!user.hasGroup) {
      return const Left(
        ValidationFailure(message: 'Join your group first to send SOS.'),
      );
    }

    final Coordinates position;
    try {
      if (!await _locationProvider.requestPermissions()) {
        return const Left(
          PermissionFailure(message: 'Allow location to send SOS.'),
        );
      }
      position = await _locationProvider.currentPosition().timeout(
        _positionTimeout,
      );
    } catch (_) {
      return const Left(
        UnknownFailure(message: 'Could not find your location. Try again.'),
      );
    }

    return _alertRepository.publish(
      Alert(
        type: AlertType.sos,
        groupId: user.groupId,
        userId: user.id,
        userName: user.name,
        position: position,
        timestamp: DateTime.now(),
      ),
    );
  }
}
