import 'package:equatable/equatable.dart';

enum SosStatus { idle, sending, sent, failure }

class SosState extends Equatable {
  final SosStatus status;
  final String? message;

  const SosState({this.status = SosStatus.idle, this.message});

  @override
  List<Object?> get props => [status, message];
}
