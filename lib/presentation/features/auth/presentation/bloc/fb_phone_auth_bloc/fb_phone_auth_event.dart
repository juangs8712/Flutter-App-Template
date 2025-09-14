part of 'fb_phone_auth_bloc.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
sealed class FBPhoneAuthEvent{
  const FBPhoneAuthEvent();
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
final class _OnUpdateState extends FBPhoneAuthEvent {
  final FBPhoneAuthState state;

  const _OnUpdateState(this.state);
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
final class OnUpdateFormFields extends FBPhoneAuthEvent {
  final String? name;
  final String? phoneNumber;
  final String? otp;
  final DialCode? dialCode;

  const OnUpdateFormFields({this.name, this.phoneNumber, this.otp, this.dialCode});
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
final class OnSentSmsRequest extends FBPhoneAuthEvent {
  const OnSentSmsRequest();
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
final class OnValidateOTP extends FBPhoneAuthEvent {
  const OnValidateOTP();
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
final class OnValidatePhoneAuthentication extends FBPhoneAuthEvent{
  const OnValidatePhoneAuthentication();
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~