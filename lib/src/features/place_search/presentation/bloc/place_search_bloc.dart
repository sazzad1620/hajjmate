import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hajjmate/src/features/place_search/domain/entities/place_search_params.dart';
import 'package:hajjmate/src/features/place_search/domain/usecases/search_places_use_case.dart';
import 'package:hajjmate/src/features/place_search/presentation/bloc/place_search_event.dart';
import 'package:hajjmate/src/features/place_search/presentation/bloc/place_search_state.dart';

class PlaceSearchBloc extends Bloc<PlaceSearchEvent, PlaceSearchState> {
  final SearchPlacesUseCase _searchPlaces;
  String _latestQuery = '';

  PlaceSearchBloc(this._searchPlaces) : super(const PlaceSearchState()) {
    on<PlaceQueryChanged>(_onQueryChanged);
    on<PlaceSearchCleared>((event, emit) {
      _latestQuery = '';
      emit(const PlaceSearchState());
    });
  }

  Future<void> _onQueryChanged(
    PlaceQueryChanged event,
    Emitter<PlaceSearchState> emit,
  ) async {
    _latestQuery = event.query;
    emit(const PlaceSearchState(status: PlaceSearchStatus.loading));
    final result = await _searchPlaces.execute(
      PlaceSearchParams(query: event.query, near: event.near),
    );
    // A slower, older search must not overwrite the newer one.
    if (event.query != _latestQuery) return;
    emit(
      result.fold(
        (failure) => PlaceSearchState(
          status: PlaceSearchStatus.failure,
          message: failure.message,
        ),
        (places) =>
            PlaceSearchState(status: PlaceSearchStatus.success, places: places),
      ),
    );
  }
}
