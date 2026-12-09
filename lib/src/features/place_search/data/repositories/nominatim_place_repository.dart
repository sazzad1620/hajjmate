import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:hajjmate/src/core/constants/app_constants.dart';
import 'package:hajjmate/src/core/errors/error_handler.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/features/place_search/data/models/place_model.dart';
import 'package:hajjmate/src/features/place_search/domain/entities/place.dart';
import 'package:hajjmate/src/features/place_search/domain/entities/place_search_params.dart';
import 'package:hajjmate/src/features/place_search/domain/repositories/place_repository.dart';
import 'package:http/http.dart' as http;

class NominatimPlaceRepository implements PlaceRepository {
  static const Duration _timeout = Duration(seconds: 10);
  // Half a degree is about 55 km, a day trip around Makkah.
  static const double _nearbyDegrees = 0.5;

  final http.Client _client;
  final ErrorHandler _errorHandler;

  NominatimPlaceRepository(this._client, this._errorHandler);

  @override
  Future<Either<Failure, List<Place>>> search(PlaceSearchParams params) async {
    final near = params.near;
    final uri = Uri.https('nominatim.openstreetmap.org', '/search', {
      'q': params.query,
      'format': 'jsonv2',
      'limit': '5',
      // Place names are in their own country's language otherwise.
      'accept-language': 'en',
      // viewbox is left, top, right, bottom. Without bounded it only ranks
      // places inside it first, so far away places can still be found.
      if (near != null)
        'viewbox':
            '${near.longitude - _nearbyDegrees},${near.latitude + _nearbyDegrees},'
            '${near.longitude + _nearbyDegrees},${near.latitude - _nearbyDegrees}',
    });
    try {
      // Nominatim's usage policy requires an identifying User-Agent.
      final response = await _client
          .get(uri, headers: {'User-Agent': AppConstants.packageName})
          .timeout(_timeout);
      if (response.statusCode != 200) return const Left(ServerFailure());

      final list = jsonDecode(response.body) as List<dynamic>;
      return Right([
        for (final item in list)
          PlaceModel.fromMap(item as Map<String, dynamic>).place,
      ]);
    } catch (e) {
      return Left(_errorHandler.handle(e));
    }
  }
}
