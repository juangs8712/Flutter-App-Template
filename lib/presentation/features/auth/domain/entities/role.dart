import '../../../../../core/logging/app_logger.dart';
import '../../../../i18n/generated/l10n.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

enum Role {
  user,
  admin;

  // -----------------------------------------------------
  factory Role.fromString(String? type) {
    switch (type?.toLowerCase()) {
      case 'user':
        return Role.user;
      case 'admin':
        return Role.admin;
      default:
        AppLogger.log(['Unknown user type: $type, defaulting to user'], name: 'Role.fromString');
        return Role.user; // Default to user if unknown
    }
  }
  // -----------------------------------------------------
  String get text {
    switch (this) {
      case Role.user  : return AppL10n().user_role_user;
      case Role.admin : return AppL10n().user_role_admin;
    }
  }
  // -----------------------------------------------------
  bool get isUser => this == Role.user;
  bool get isAdmin => this == Role.admin;
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~