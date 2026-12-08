import 'package:hajjmate/src/features/alerts/domain/entities/alert.dart';

// What a Hajji's phone says about its own zone event.
abstract class ZoneEventText {
  String titleOf(Alert alert);

  String bodyOf(Alert alert);
}
