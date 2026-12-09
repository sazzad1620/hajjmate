import 'package:equatable/equatable.dart';
import 'package:hajjmate/src/shared/models/coordinates.dart';

abstract class PlaceSearchEvent extends Equatable {
  const PlaceSearchEvent();

  @override
  List<Object?> get props => [];
}

class PlaceQueryChanged extends PlaceSearchEvent {
  final String query;
  final Coordinates? near;

  const PlaceQueryChanged(this.query, {this.near});

  @override
  List<Object?> get props => [query, near];
}

class PlaceSearchCleared extends PlaceSearchEvent {
  const PlaceSearchCleared();
}
