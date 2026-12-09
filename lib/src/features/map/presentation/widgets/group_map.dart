import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:hajjmate/src/core/constants/app_constants.dart';
import 'package:hajjmate/src/features/map/presentation/widgets/member_marker.dart';
import 'package:hajjmate/src/features/place_search/presentation/widgets/place_search_bar.dart';
import 'package:hajjmate/src/features/map/presentation/widgets/own_position_dot.dart';
import 'package:hajjmate/src/features/map/presentation/widgets/member_sheet.dart';
import 'package:hajjmate/src/features/tracking/domain/entities/location_update.dart';
import 'package:hajjmate/src/features/zones/domain/entities/zone.dart';
import 'package:hajjmate/src/shared/models/coordinates.dart';
import 'package:hajjmate/src/features/zones/presentation/widgets/zone_layers.dart';
import 'package:hajjmate/src/shared/widgets/map/osm_tile_layer.dart';
import 'package:latlong2/latlong.dart';

class GroupMap extends StatefulWidget {
  final List<LocationUpdate> members;
  final List<Zone> zones;
  final Coordinates? ownPosition;
  final bool isLoading;
  // Shown under the search box, at the top of the map.
  final Widget? header;

  const GroupMap({
    super.key,
    this.members = const [],
    this.zones = const [],
    this.ownPosition,
    this.isLoading = false,
    this.header,
  });

  @override
  State<GroupMap> createState() => _GroupMapState();
}

class _GroupMapState extends State<GroupMap> {
  static const LatLng _fallbackCenter = LatLng(21.4225, 39.8262);
  static const double _fallbackZoom = 12;
  static const double _maxFitZoom = 16;

  final MapController _controller = MapController();
  Timer? _staleCheck;
  bool _mapReady = false;
  bool _fitted = false;

  @override
  void initState() {
    super.initState();
    // Repaints so pins turn grey even when no new location arrives.
    _staleCheck = Timer.periodic(
      AppConstants.locationUpdateInterval,
      (_) => setState(() {}),
    );
  }

  @override
  void didUpdateWidget(GroupMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    _fitOnce();
  }

  @override
  void dispose() {
    _staleCheck?.cancel();
    _controller.dispose();
    super.dispose();
  }

  List<LatLng> _points() {
    final own = widget.ownPosition;
    return [
      if (own != null) LatLng(own.latitude, own.longitude),
      for (final member in widget.members) _pointOf(member),
      for (final zone in widget.zones)
        LatLng(zone.centre.latitude, zone.centre.longitude),
    ];
  }

  CameraFit _fitOf(List<LatLng> points) => CameraFit.coordinates(
    coordinates: points,
    padding: const EdgeInsets.all(72),
    maxZoom: _maxFitZoom,
  );

  void _fitOnce() {
    final points = _points();
    if (!_mapReady || _fitted || points.isEmpty) return;
    _fitted = true;
    _controller.fitCamera(_fitOf(points));
  }

  Coordinates _mapCentre() {
    final centre = _mapReady ? _controller.camera.center : _fallbackCenter;
    return Coordinates(latitude: centre.latitude, longitude: centre.longitude);
  }

  void _moveTo(Coordinates place) {
    if (!_mapReady) return;
    _controller.move(LatLng(place.latitude, place.longitude), _maxFitZoom);
  }

  LatLng _pointOf(LocationUpdate member) =>
      LatLng(member.position.latitude, member.position.longitude);

  @override
  Widget build(BuildContext context) {
    // Building the map only now makes it open at the right place.
    final now = DateTime.now();
    final points = _points();

    return Stack(
      children: [
        if (widget.isLoading)
          const Center(child: CircularProgressIndicator())
        else
          _buildMap(now, points),
        SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (!widget.isLoading)
                    PlaceSearchBar(onSelected: _moveTo, mapCentre: _mapCentre),
                  if (widget.header != null) widget.header!,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMap(DateTime now, List<LatLng> points) {
    return FlutterMap(
      mapController: _controller,
      options: MapOptions(
        // Not initialCameraFit: with it the tiles stay grey until a drag.
        initialCenter: points.isEmpty ? _fallbackCenter : points.first,
        initialZoom: points.isEmpty ? _fallbackZoom : _maxFitZoom,
        onMapReady: () {
          _mapReady = true;
          // The map has its real size only after this frame.
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _fitOnce();
          });
        },
      ),
      children: [
        OsmTileLayer(),
        ...zoneLayers(context, widget.zones),
        MarkerLayer(
          markers: [
            for (final member in widget.members)
              Marker(
                point: _pointOf(member),
                width: 120,
                height: 68,
                alignment: Alignment.topCenter,
                child: MemberMarker(
                  name: member.name,
                  isStale:
                      now.difference(member.timestamp) >
                      AppConstants.staleLocationAfter,
                  onTap: () => MemberSheet.show(context, member),
                ),
              ),
          ],
        ),
        if (widget.ownPosition != null)
          MarkerLayer(
            markers: [
              Marker(
                point: LatLng(
                  widget.ownPosition!.latitude,
                  widget.ownPosition!.longitude,
                ),
                width: 22,
                height: 22,
                child: const OwnPositionDot(),
              ),
            ],
          ),
        const RichAttributionWidget(
          attributions: [TextSourceAttribution('OpenStreetMap contributors')],
        ),
      ],
    );
  }
}
