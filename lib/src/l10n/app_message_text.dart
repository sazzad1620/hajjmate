import 'package:flutter/widgets.dart';
import 'package:hajjmate/src/core/constants/app_constants.dart';
import 'package:hajjmate/src/core/errors/app_message.dart';
import 'package:hajjmate/src/core/utils/validators.dart';
import 'package:hajjmate/src/l10n/l10n.dart';

extension AppMessageText on AppMessage {
  String text(AppLocalizations l10n) => switch (this) {
    AppMessage.noInternet => l10n.noInternet,
    AppMessage.authFailed => l10n.authFailed,
    AppMessage.permissionDenied => l10n.permissionDenied,
    AppMessage.invalidData => l10n.invalidData,
    AppMessage.serverError => l10n.serverError,
    AppMessage.unknownError => l10n.unknownError,
    AppMessage.profileNotFound => l10n.profileNotFound,
    AppMessage.profileLoadFailed => l10n.profileLoadFailed,
    AppMessage.emailNotValid => l10n.emailNotValid,
    AppMessage.wrongCredentials => l10n.wrongCredentials,
    AppMessage.emailInUse => l10n.emailInUse,
    AppMessage.weakPassword => l10n.weakPassword,
    AppMessage.accountDisabled => l10n.accountDisabled,
    AppMessage.tooManyAttempts => l10n.tooManyAttempts,
    AppMessage.groupNotFound => l10n.groupNotFound,
    AppMessage.groupFull => l10n.groupFull,
    AppMessage.onlyHajjiCanJoin => l10n.onlyHajjiCanJoin,
    AppMessage.alreadyInGroup => l10n.alreadyInGroup,
    AppMessage.noGroupWithCode => l10n.noGroupWithCode,
    AppMessage.onlyLeaderCanCreate => l10n.onlyLeaderCanCreate,
    AppMessage.alreadyHaveGroup => l10n.alreadyHaveGroup,
    AppMessage.createGroupFirst => l10n.createGroupFirst,
    AppMessage.joinGroupToShare => l10n.joinGroupToShare,
    AppMessage.joinGroupToSos => l10n.joinGroupToSos,
    AppMessage.locationToSeeSelf => l10n.locationToSeeSelf,
    AppMessage.locationToShare => l10n.locationToShare,
    AppMessage.locationToSos => l10n.locationToSos,
    AppMessage.locationAllTheTime => l10n.locationAllTheTime,
    AppMessage.locationNotFound => l10n.locationNotFound,
    AppMessage.tapToPlaceZone => l10n.tapToPlaceZone,
    AppMessage.zoneNameRequired => l10n.zoneNameRequired,
    AppMessage.zoneRadiusTooSmall => l10n.zoneRadiusTooSmall(
      AppConstants.minZoneRadiusM.round(),
    ),
    AppMessage.tooManyZones => l10n.tooManyZones(AppConstants.maxZonesPerGroup),
    AppMessage.groupNameRequired => l10n.groupNameRequired,
    AppMessage.taskTitleRequired => l10n.taskTitleRequired,
    AppMessage.nameRequired => l10n.nameRequired,
    AppMessage.joinCodeRequired => l10n.joinCodeRequired,
    AppMessage.phoneNotValid => l10n.phoneNotValid,
    AppMessage.emailRequired => l10n.emailRequired,
    AppMessage.passwordTooShort => l10n.passwordTooShort(
      Validators.minPasswordLength,
    ),
  };
}

extension LocalizedValidator on AppMessage? Function(String?) {
  FormFieldValidator<String> localized(AppLocalizations l10n) =>
      (value) => this(value)?.text(l10n);
}
