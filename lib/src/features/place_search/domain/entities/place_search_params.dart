import 'package:equatable/equatable.dart';
import 'package:hajjmate/src/shared/models/coordinates.dart';

class PlaceSearchParams extends Equatable {
  final String query;
  // Results close to this point are ranked first.
  final Coordinates? near;

  const PlaceSearchParams({required this.query, this.near});

  @override
  List<Object?> get props => [query, near];
}
