import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:hajjmate/src/features/sos/presentation/widgets/sos_button.dart';
import 'package:hajjmate/src/features/group/presentation/widgets/no_group_card.dart';
import 'package:hajjmate/src/features/tracking/presentation/widgets/location_sharing_card.dart';
import 'package:hajjmate/src/features/zones/presentation/widgets/geofence_permission_banner.dart';

class ScreenHajjiHome extends StatelessWidget {
  const ScreenHajjiHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 8),
            Text(
              context.l10n.home,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 24),
            const NoGroupCard(),
            const GeofencePermissionBanner(),
            const LocationSharingCard(),
            const SizedBox(height: 24),
            const SosButton(),
            // Keeps the button above the floating bottom bar.
            const SizedBox(height: 96),
          ],
        ),
      ),
    );
  }
}
