import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hajjmate/src/core/errors/error_handler.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/features/place_search/data/repositories/nominatim_place_repository.dart';
import 'package:hajjmate/src/features/place_search/domain/entities/place_search_params.dart';
import 'package:hajjmate/src/shared/models/coordinates.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  NominatimPlaceRepository repositoryFor(MockClientHandler handler) =>
      NominatimPlaceRepository(MockClient(handler), ErrorHandler());

  test('parses places and sends a User-Agent', () async {
    late http.Request sent;
    final repository = repositoryFor((request) async {
      sent = request;
      return http.Response(
        '[{"display_name":"Mina, Makkah","lat":"21.4133","lon":"39.8933"}]',
        200,
      );
    });

    final result = await repository.search(
      const PlaceSearchParams(query: 'Mina'),
    );

    final places = result.getOrElse(() => []);
    expect(places.single.name, 'Mina, Makkah');
    expect(
      places.single.position,
      const Coordinates(latitude: 21.4133, longitude: 39.8933),
    );
    expect(sent.headers['User-Agent'], isNotEmpty);
    expect(sent.url.queryParameters['q'], 'Mina');
    expect(sent.url.queryParameters['accept-language'], 'en');
  });

  test('returns ServerFailure for a bad status', () async {
    final repository = repositoryFor((_) async => http.Response('', 503));

    expect(
      (await repository.search(
        const PlaceSearchParams(query: 'Mina'),
      )).swap().getOrElse(() => throw 0),
      isA<ServerFailure>(),
    );
  });

  test('returns NetworkFailure when offline', () async {
    final repository = repositoryFor(
      (_) async => throw const SocketException(''),
    );

    expect(
      (await repository.search(
        const PlaceSearchParams(query: 'Mina'),
      )).swap().getOrElse(() => throw 0),
      isA<NetworkFailure>(),
    );
  });

  test('sends a viewbox around the point to search near', () async {
    late http.Request sent;
    final repository = repositoryFor((request) async {
      sent = request;
      return http.Response('[]', 200);
    });

    await repository.search(
      const PlaceSearchParams(
        query: 'Mina',
        near: Coordinates(latitude: 21.0, longitude: 39.0),
      ),
    );

    expect(sent.url.queryParameters['viewbox'], '38.5,21.5,39.5,20.5');
    expect(sent.url.queryParameters.containsKey('bounded'), isFalse);
  });
}
