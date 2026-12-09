import 'package:dartz/dartz.dart';
import 'package:hajjmate/src/core/constants/app_constants.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/core/interfaces/use_case.dart';
import 'package:hajjmate/src/features/place_search/domain/entities/place.dart';
import 'package:hajjmate/src/features/place_search/domain/entities/place_search_params.dart';
import 'package:hajjmate/src/features/place_search/domain/repositories/place_repository.dart';

class SearchPlacesUseCase implements UseCase<PlaceSearchParams, List<Place>> {
  final PlaceRepository _repository;

  SearchPlacesUseCase(this._repository);

  @override
  Future<Either<Failure, List<Place>>> execute(PlaceSearchParams params) async {
    final trimmed = params.query.trim();
    // Short queries match too much and waste the geocoder's rate limit.
    if (trimmed.length < AppConstants.minPlaceQueryLength) {
      return const Right([]);
    }
    return _repository.search(
      PlaceSearchParams(query: trimmed, near: params.near),
    );
  }
}
