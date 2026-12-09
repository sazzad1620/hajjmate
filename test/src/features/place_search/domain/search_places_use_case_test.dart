import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/features/place_search/domain/entities/place.dart';
import 'package:hajjmate/src/features/place_search/domain/entities/place_search_params.dart';
import 'package:hajjmate/src/features/place_search/domain/repositories/place_repository.dart';
import 'package:hajjmate/src/features/place_search/domain/usecases/search_places_use_case.dart';
import 'package:hajjmate/src/shared/models/coordinates.dart';
import 'package:mocktail/mocktail.dart';

class MockPlaceRepository extends Mock implements PlaceRepository {}

void main() {
  late MockPlaceRepository repository;
  late SearchPlacesUseCase useCase;

  const place = Place(
    name: 'Masjid al-Haram',
    position: Coordinates(latitude: 21.4225, longitude: 39.8262),
  );

  setUpAll(() => registerFallbackValue(const PlaceSearchParams(query: '')));

  setUp(() {
    repository = MockPlaceRepository();
    useCase = SearchPlacesUseCase(repository);
  });

  test('searches with the trimmed query', () async {
    when(
      () => repository.search(const PlaceSearchParams(query: 'Mina')),
    ).thenAnswer((_) async => Right([place]));

    final result = await useCase.execute(
      const PlaceSearchParams(query: '  Mina '),
    );

    expect(result.getOrElse(() => []), [place]);
  });

  test('skips the request for a short query', () async {
    final result = await useCase.execute(
      const PlaceSearchParams(query: ' ab '),
    );

    expect(result, const Right<Failure, List<Place>>([]));
    verifyNever(() => repository.search(any()));
  });

  test('passes a failure through', () async {
    when(
      () => repository.search(any()),
    ).thenAnswer((_) async => const Left(NetworkFailure()));

    final result = await useCase.execute(
      const PlaceSearchParams(query: 'Mina'),
    );

    expect(result, const Left<Failure, List<Place>>(NetworkFailure()));
  });

  test('keeps the point to search near', () async {
    const near = Coordinates(latitude: 21.4, longitude: 39.8);
    when(
      () =>
          repository.search(const PlaceSearchParams(query: 'Mina', near: near)),
    ).thenAnswer((_) async => Right([place]));

    final result = await useCase.execute(
      const PlaceSearchParams(query: 'Mina', near: near),
    );

    expect(result.getOrElse(() => []), [place]);
  });
}
