import 'package:equatable/equatable.dart';
import 'package:hajjmate/src/core/errors/app_message.dart';
import 'package:hajjmate/src/features/place_search/domain/entities/place.dart';

enum PlaceSearchStatus { idle, loading, success, failure }

class PlaceSearchState extends Equatable {
  final PlaceSearchStatus status;
  final List<Place> places;
  final AppMessage? message;

  const PlaceSearchState({
    this.status = PlaceSearchStatus.idle,
    this.places = const [],
    this.message,
  });

  @override
  List<Object?> get props => [status, places, message];
}
