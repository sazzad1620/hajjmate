import 'package:hajjmate/src/l10n/app_message_text.dart';
import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:go_router/go_router.dart';
import 'package:hajjmate/src/core/constants/app_constants.dart';
import 'package:hajjmate/src/core/utils/validators.dart';
import 'package:hajjmate/src/features/place_search/presentation/widgets/place_search_bar.dart';
import 'package:hajjmate/src/features/zones/domain/entities/zone.dart';
import 'package:hajjmate/src/features/zones/presentation/bloc/zone_form_bloc.dart';
import 'package:hajjmate/src/features/zones/presentation/bloc/zone_form_event.dart';
import 'package:hajjmate/src/features/zones/presentation/bloc/zone_form_state.dart';
import 'package:hajjmate/src/shared/models/coordinates.dart';
import 'package:hajjmate/src/shared/theme/app_colors.dart';
import 'package:hajjmate/src/shared/widgets/buttons/base_button.dart';
import 'package:hajjmate/src/shared/widgets/inputfields/base_input.dart';
import 'package:hajjmate/src/shared/widgets/map/osm_tile_layer.dart';
import 'package:hajjmate/src/shared/widgets/toast/app_toast.dart';
import 'package:latlong2/latlong.dart';

class ScreenZoneForm extends StatefulWidget {
  final Zone? zone;

  const ScreenZoneForm({super.key, this.zone});

  @override
  State<ScreenZoneForm> createState() => _ScreenZoneFormState();
}

class _ScreenZoneFormState extends State<ScreenZoneForm> {
  static const LatLng _fallbackCenter = LatLng(21.4225, 39.8262);

  final _formKey = GlobalKey<FormState>();
  late final _nameController = TextEditingController(text: widget.zone?.name);
  final _mapController = MapController();
  bool _mapReady = false;

  @override
  void dispose() {
    _nameController.dispose();
    _mapController.dispose();
    super.dispose();
  }

  // The position can arrive before or after the map is ready.
  void _moveToStart(Coordinates? start) {
    if (!_mapReady || start == null) return;
    _mapController.move(LatLng(start.latitude, start.longitude), 16);
  }

  Coordinates _mapCentre() {
    final centre = _mapReady ? _mapController.camera.center : _fallbackCenter;
    return Coordinates(latitude: centre.latitude, longitude: centre.longitude);
  }

  void _moveTo(Coordinates place) {
    if (!_mapReady) return;
    _mapController.move(LatLng(place.latitude, place.longitude), 16);
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<ZoneFormBloc>().add(ZoneSubmitted(_nameController.text));
  }

  Future<void> _confirmDelete() async {
    final bloc = context.read<ZoneFormBloc>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.deleteZoneTitle),
        content: Text(context.l10n.cannotUndo),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(context.l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: TextButton.styleFrom(foregroundColor: AppColors.danger),
            child: Text(context.l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed == true) bloc.add(const ZoneDeleted());
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isEditing = widget.zone != null;

    return MultiBlocListener(
      listeners: [
        BlocListener<ZoneFormBloc, ZoneFormState>(
          listener: (context, state) {
            if (state.status == ZoneFormStatus.success) context.pop();
            if (state.status == ZoneFormStatus.failure) {
              showAppToast(
                context,
                state.message?.text(context.l10n) ??
                    context.l10n.zoneSaveFailed,
              );
            }
          },
        ),
        BlocListener<ZoneFormBloc, ZoneFormState>(
          listenWhen: (before, after) =>
              before.startPosition != after.startPosition,
          listener: (context, state) => _moveToStart(state.startPosition),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: Text(isEditing ? context.l10n.editZone : context.l10n.newZone),
        ),
        body: BlocBuilder<ZoneFormBloc, ZoneFormState>(
          builder: (context, state) {
            final centre = state.centre;
            final point = centre == null
                ? null
                : LatLng(centre.latitude, centre.longitude);

            return Column(
              children: [
                Expanded(
                  child: Stack(
                    children: [
                      FlutterMap(
                        mapController: _mapController,
                        options: MapOptions(
                          initialCenter: _fallbackCenter,
                          initialZoom: 14,
                          onMapReady: () {
                            _mapReady = true;
                            _moveToStart(state.startPosition);
                          },
                          onTap: (_, tapped) =>
                              context.read<ZoneFormBloc>().add(
                                ZoneCentreSelected(
                                  Coordinates(
                                    latitude: tapped.latitude,
                                    longitude: tapped.longitude,
                                  ),
                                ),
                              ),
                        ),
                        children: [
                          OsmTileLayer(),
                          if (point != null)
                            CircleLayer(
                              circles: [
                                CircleMarker(
                                  point: point,
                                  radius: state.radiusM,
                                  useRadiusInMeter: true,
                                  color: colors.primary.withValues(alpha: 0.2),
                                  borderColor: colors.primary,
                                  borderStrokeWidth: 2,
                                ),
                              ],
                            ),
                          if (point != null)
                            MarkerLayer(
                              markers: [
                                Marker(
                                  point: point,
                                  child: Icon(
                                    Icons.pin_drop_rounded,
                                    color: colors.primary,
                                    size: 36,
                                  ),
                                ),
                              ],
                            ),
                          const RichAttributionWidget(
                            attributions: [
                              TextSourceAttribution(
                                'OpenStreetMap contributors',
                              ),
                            ],
                          ),
                        ],
                      ),
                      Align(
                        alignment: Alignment.topCenter,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              PlaceSearchBar(
                                onSelected: _moveTo,
                                mapCentre: _mapCentre,
                              ),
                              if (point == null)
                                Card(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 10,
                                    ),
                                    child: Text(context.l10n.tapMapToPlace),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          BaseInput(
                            label: context.l10n.zoneName,
                            controller: _nameController,
                            validator: Validators.zoneName.localized(
                              context.l10n,
                            ),
                            textInputAction: TextInputAction.done,
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(context.l10n.radius),
                              Text(
                                '${state.radiusM.round()} m',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ],
                          ),
                          Slider(
                            min: AppConstants.minZoneRadiusM,
                            max: AppConstants.maxZoneRadiusM,
                            divisions: 40,
                            value: state.radiusM,
                            onChanged: (value) => context
                                .read<ZoneFormBloc>()
                                .add(ZoneRadiusChanged(value)),
                          ),
                          const SizedBox(height: 8),
                          BaseButton(
                            label: context.l10n.saveZone,
                            isLoading:
                                state.status == ZoneFormStatus.submitting,
                            onPressed: _submit,
                          ),
                          if (isEditing)
                            TextButton(
                              onPressed:
                                  state.status == ZoneFormStatus.submitting
                                  ? null
                                  : _confirmDelete,
                              style: TextButton.styleFrom(
                                foregroundColor: AppColors.danger,
                              ),
                              child: Text(context.l10n.deleteZone),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
