import 'package:hajjmate/src/core/errors/app_message.dart';

class Validators {
  Validators._();

  static final RegExp _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final RegExp _phone = RegExp(r'^\+?[0-9]{10,15}$');

  static const int minPasswordLength = 6;

  static AppMessage? name(String? value) {
    if (value == null || value.trim().isEmpty) return AppMessage.nameRequired;
    return null;
  }

  static AppMessage? zoneName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppMessage.zoneNameRequired;
    }
    return null;
  }

  static AppMessage? taskTitle(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppMessage.taskTitleRequired;
    }
    return null;
  }

  static AppMessage? groupName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppMessage.groupNameRequired;
    }
    return null;
  }

  static AppMessage? joinCode(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppMessage.joinCodeRequired;
    }
    return null;
  }

  static AppMessage? phone(String? value) {
    if (value == null || !_phone.hasMatch(value.trim())) {
      return AppMessage.phoneNotValid;
    }
    return null;
  }

  static AppMessage? email(String? value) {
    if (value == null || !_email.hasMatch(value.trim())) {
      return AppMessage.emailRequired;
    }
    return null;
  }

  static AppMessage? password(String? value) {
    if (value == null || value.length < minPasswordLength) {
      return AppMessage.passwordTooShort;
    }
    return null;
  }
}
