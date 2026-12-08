import 'package:equatable/equatable.dart';

abstract class SosEvent extends Equatable {
  const SosEvent();

  @override
  List<Object?> get props => [];
}

class SosConfirmed extends SosEvent {
  const SosConfirmed();
}
