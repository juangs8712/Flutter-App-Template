part of 'email_auth_bloc.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
sealed class EmailAuthEvent {
  const EmailAuthEvent();
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
final class _OnUpdateState extends EmailAuthEvent {
  final EmailAuthState state;

  const _OnUpdateState(this.state);
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
final class OnUpdateEmailAuthFormFields extends EmailAuthEvent {
  final String? name;
  final String? email;
  final String? password;
  final String? confirmPassword;

  const OnUpdateEmailAuthFormFields({
    this.name,
    this.email,
    this.password,
    this.confirmPassword,
  });
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
final class OnResetFormFields extends EmailAuthEvent {
  const OnResetFormFields();
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
final class OnLoginWithEmail extends EmailAuthEvent {
  const OnLoginWithEmail();
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
final class OnRegisterWithEmail extends EmailAuthEvent {
  const OnRegisterWithEmail();
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~