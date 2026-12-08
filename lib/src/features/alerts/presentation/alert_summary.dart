import 'package:hajjmate/src/features/alerts/domain/entities/alert.dart';
import 'package:hajjmate/src/features/alerts/domain/entities/alert_type.dart';
import 'package:hajjmate/src/l10n/l10n.dart';

extension LocalizedAlert on Alert {
  String localizedSummary(AppLocalizations l10n) => switch (type) {
    AlertType.enter => l10n.enteredZone(userName, zoneName),
    AlertType.exit => l10n.leftZone(userName, zoneName),
    AlertType.sos => l10n.needsHelp(userName),
  };
}
