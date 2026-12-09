import 'package:hajjmate/src/features/place_search/domain/entities/place.dart';
import 'package:hajjmate/src/shared/models/coordinates.dart';

class PlaceModel {
  final Place place;

  PlaceModel._(this.place);

  // Nominatim sends the coordinates as strings.
  factory PlaceModel.fromMap(Map<String, dynamic> map) => PlaceModel._(
    Place(
      name: map['display_name'] as String,
      position: Coordinates(
        latitude: double.parse(map['lat'] as String),
        longitude: double.parse(map['lon'] as String),
      ),
    ),
  );
}
