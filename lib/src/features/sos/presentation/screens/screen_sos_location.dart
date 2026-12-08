import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:hajjmate/src/core/utils/time_formatter.dart';
import 'package:hajjmate/src/features/alerts/domain/entities/alert.dart';
import 'package:hajjmate/src/shared/theme/app_colors.dart';
import 'package:hajjmate/src/shared/widgets/map/osm_tile_layer.dart';
import 'package:latlong2/latlong.dart';

// Where the Hajji was when the SOS was sent.
class ScreenSosLocation extends StatelessWidget {
  final Alert alert;

  const ScreenSosLocation({super.key, required this.alert});

  @override
  Widget build(BuildContext context) {
    final point = LatLng(alert.position.latitude, alert.position.longitude);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${alert.userName}, ${TimeFormatter.ago(alert.timestamp, context.l10n)}',
        ),
      ),
      body: FlutterMap(
        options: MapOptions(initialCenter: point, initialZoom: 17),
        children: [
          OsmTileLayer(),
          MarkerLayer(
            markers: [
              Marker(
                point: point,
                width: 48,
                height: 48,
                alignment: Alignment.topCenter,
                child: const Icon(
                  Icons.location_on_rounded,
                  color: AppColors.danger,
                  size: 48,
                ),
              ),
            ],
          ),
          const RichAttributionWidget(
            attributions: [TextSourceAttribution('OpenStreetMap contributors')],
          ),
        ],
      ),
    );
  }
}
