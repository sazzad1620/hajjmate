import 'package:hajjmate/src/features/alerts/domain/entities/alert.dart';
import 'package:hajjmate/src/features/alerts/domain/entities/alert_type.dart';
import 'package:hajjmate/src/features/alerts/domain/services/zone_event_text.dart';
import 'package:hajjmate/src/l10n/l10n.dart';

class LocalizedZoneEventText implements ZoneEventText {
  final AppLocalizations _l10n;

  LocalizedZoneEventText(this._l10n);

  @override
  String titleOf(Alert alert) => _l10n.zoneAlertTitle;

  @override
  String bodyOf(Alert alert) => alert.type == AlertType.enter
      ? _l10n.youEntered(alert.zoneName)
      : _l10n.youLeft(alert.zoneName);
}
