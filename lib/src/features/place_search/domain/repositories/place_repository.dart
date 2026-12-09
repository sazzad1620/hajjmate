import 'package:dartz/dartz.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/features/place_search/domain/entities/place.dart';
import 'package:hajjmate/src/features/place_search/domain/entities/place_search_params.dart';

abstract interface class PlaceRepository {
  Future<Either<Failure, List<Place>>> search(PlaceSearchParams params);
}
