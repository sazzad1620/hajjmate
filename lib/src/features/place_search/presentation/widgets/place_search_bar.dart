import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hajjmate/src/config/di/injection_container.dart';
import 'package:hajjmate/src/core/constants/app_constants.dart';
import 'package:hajjmate/src/features/place_search/presentation/bloc/place_search_bloc.dart';
import 'package:hajjmate/src/features/place_search/presentation/bloc/place_search_event.dart';
import 'package:hajjmate/src/features/place_search/presentation/bloc/place_search_state.dart';
import 'package:hajjmate/src/l10n/app_message_text.dart';
import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:hajjmate/src/shared/models/coordinates.dart';

class PlaceSearchBar extends StatelessWidget {
  final ValueChanged<Coordinates> onSelected;
  // Read when a search starts, so results near the visible map come first.
  final Coordinates Function() mapCentre;

  const PlaceSearchBar({
    super.key,
    required this.onSelected,
    required this.mapCentre,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PlaceSearchBloc>(),
      child: _SearchField(onSelected: onSelected, mapCentre: mapCentre),
    );
  }
}

class _SearchField extends StatefulWidget {
  final ValueChanged<Coordinates> onSelected;
  final Coordinates Function() mapCentre;

  const _SearchField({required this.onSelected, required this.mapCentre});

  @override
  State<_SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<_SearchField> {
  final _controller = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  // Waits for a pause in typing to stay within the geocoder's rate limit.
  void _onChanged(String query) {
    _debounce?.cancel();
    final bloc = context.read<PlaceSearchBloc>();
    if (query.trim().length < AppConstants.minPlaceQueryLength) {
      bloc.add(const PlaceSearchCleared());
      return;
    }
    _debounce = Timer(
      AppConstants.placeSearchDebounce,
      () => bloc.add(PlaceQueryChanged(query, near: widget.mapCentre())),
    );
  }

  void _clear() {
    _debounce?.cancel();
    _controller.clear();
    context.read<PlaceSearchBloc>().add(const PlaceSearchCleared());
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _controller,
              onChanged: _onChanged,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: context.l10n.searchPlace,
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: ListenableBuilder(
                  listenable: _controller,
                  builder: (_, _) => _controller.text.isEmpty
                      ? const SizedBox.shrink()
                      : IconButton(
                          icon: const Icon(Icons.close_rounded),
                          onPressed: _clear,
                        ),
                ),
                border: InputBorder.none,
              ),
            ),
            BlocBuilder<PlaceSearchBloc, PlaceSearchState>(
              builder: (context, state) => switch (state.status) {
                PlaceSearchStatus.idle => const SizedBox.shrink(),
                PlaceSearchStatus.loading => const LinearProgressIndicator(),
                PlaceSearchStatus.failure => _Note(
                  state.message?.text(context.l10n) ??
                      context.l10n.unknownError,
                ),
                PlaceSearchStatus.success when state.places.isEmpty => _Note(
                  context.l10n.noPlacesFound,
                ),
                PlaceSearchStatus.success => Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (final place in state.places)
                      ListTile(
                        dense: true,
                        title: Text(
                          place.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        onTap: () {
                          FocusScope.of(context).unfocus();
                          context.read<PlaceSearchBloc>().add(
                            const PlaceSearchCleared(),
                          );
                          widget.onSelected(place.position);
                        },
                      ),
                  ],
                ),
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _Note extends StatelessWidget {
  final String text;

  const _Note(this.text);

  @override
  Widget build(BuildContext context) =>
      Padding(padding: const EdgeInsets.all(16), child: Text(text));
}
