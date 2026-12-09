import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hajjmate/src/core/errors/app_message.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/features/place_search/domain/entities/place.dart';
import 'package:hajjmate/src/features/place_search/domain/entities/place_search_params.dart';
import 'package:hajjmate/src/features/place_search/domain/usecases/search_places_use_case.dart';
import 'package:hajjmate/src/features/place_search/presentation/bloc/place_search_bloc.dart';
import 'package:hajjmate/src/features/place_search/presentation/bloc/place_search_event.dart';
import 'package:hajjmate/src/features/place_search/presentation/bloc/place_search_state.dart';
import 'package:hajjmate/src/shared/models/coordinates.dart';
import 'package:mocktail/mocktail.dart';

class MockSearchPlaces extends Mock implements SearchPlacesUseCase {}

void main() {
  late MockSearchPlaces searchPlaces;
  late PlaceSearchBloc bloc;

  const place = Place(
    name: 'Mina',
    position: Coordinates(latitude: 21.4133, longitude: 39.8933),
  );

  setUpAll(() => registerFallbackValue(const PlaceSearchParams(query: '')));

  setUp(() {
    searchPlaces = MockSearchPlaces();
    bloc = PlaceSearchBloc(searchPlaces);
  });

  tearDown(() => bloc.close());

  test('emits loading then the places', () async {
    when(
      () => searchPlaces.execute(const PlaceSearchParams(query: 'Mina')),
    ).thenAnswer((_) async => Right([place]));

    final expected = expectLater(
      bloc.stream,
      emitsInOrder([
        const PlaceSearchState(status: PlaceSearchStatus.loading),
        const PlaceSearchState(
          status: PlaceSearchStatus.success,
          places: [place],
        ),
      ]),
    );
    bloc.add(const PlaceQueryChanged('Mina'));
    await expected;
  });

  test('emits loading then the failure message', () async {
    when(
      () => searchPlaces.execute(any()),
    ).thenAnswer((_) async => const Left(NetworkFailure()));

    final expected = expectLater(
      bloc.stream,
      emitsInOrder([
        const PlaceSearchState(status: PlaceSearchStatus.loading),
        const PlaceSearchState(
          status: PlaceSearchStatus.failure,
          message: AppMessage.noInternet,
        ),
      ]),
    );
    bloc.add(const PlaceQueryChanged('Mina'));
    await expected;
  });

  test('clearing resets to idle', () async {
    when(
      () => searchPlaces.execute(any()),
    ).thenAnswer((_) async => Right([place]));
    bloc.add(const PlaceQueryChanged('Mina'));
    await bloc.stream.firstWhere((s) => s.status == PlaceSearchStatus.success);

    bloc.add(const PlaceSearchCleared());

    expect(await bloc.stream.first, const PlaceSearchState());
  });
}
