import 'package:equatable/equatable.dart';
import 'package:hajjmate/src/shared/models/coordinates.dart';

class Place extends Equatable {
  final String name;
  final Coordinates position;

  const Place({required this.name, required this.position});

  @override
  List<Object?> get props => [name, position];
}
