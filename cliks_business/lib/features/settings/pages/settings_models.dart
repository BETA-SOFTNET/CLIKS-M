import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// Data supplied by the application's account/settings providers.
/// Missing values remain empty or unavailable; this class invents no account data.
@immutable
class SettingsSnapshot {
  SettingsSnapshot({
    required this.accountKey,
    Map<String, Object?> fields = const {},
    Set<String> editableFields = const {},
    Map<String, List<String>> options = const {},
    this.profileImage,
    this.currentPlan,
    this.renewalDate,
    this.subscriptionStatus,
    this.finProVerified,
  }) : fields = Map.unmodifiable(fields),
       editableFields = Set.unmodifiable(editableFields),
       options = Map.unmodifiable({
         for (final entry in options.entries)
           entry.key: List<String>.unmodifiable(entry.value),
       });

  final String accountKey;
  final Map<String, Object?> fields;
  final Set<String> editableFields;
  final Map<String, List<String>> options;
  final ImageProvider<Object>? profileImage;
  final String? currentPlan;
  final String? renewalDate;
  final String? subscriptionStatus;

  /// Null means verification status has not been supplied by the server.
  final bool? finProVerified;
}

/// Keys at the UI boundary. Map these to the existing API/provider schema in the
/// parent widget. Password fields are submitted only when the user enters them.
abstract final class SettingField {
  static const fullName = 'fullName';
  static const businessName = 'businessName';
  static const email = 'email';
  static const phone = 'phone';
  static const gstNumber = 'gstNumber';
  static const website = 'website';
  static const companyAddress = 'companyAddress';
  static const city = 'city';
  static const applicationName = 'applicationName';
  static const currency = 'currency';
  static const timezone = 'timezone';
  static const language = 'language';
  static const dateFormat = 'dateFormat';
  static const numberFormat = 'numberFormat';
  static const currentPassword = 'currentPassword';
  static const newPassword = 'newPassword';
  static const confirmPassword = 'confirmPassword';
  static const sessionTimeout = 'sessionTimeout';
  static const twoFactor = 'twoFactor';
  static const emailNotifications = 'emailNotifications';
  static const pushNotifications = 'pushNotifications';
  static const smsNotifications = 'smsNotifications';
  static const weeklyReports = 'weeklyReports';
  static const emailDigest = 'emailDigest';
  static const darkMode = 'darkMode';
  static const compactMode = 'compactMode';
  static const fontSize = 'fontSize';
  static const developerMode = 'developerMode';
}
