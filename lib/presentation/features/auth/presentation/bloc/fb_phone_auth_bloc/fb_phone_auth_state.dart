part of 'fb_phone_auth_bloc.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
final class FBPhoneAuthState extends Equatable with AuthStatusMixin, BlocStatusMixin, MessageStateMixin, FormzMixin {
  @override
  final AuthStatusType authStatus;
  @override
  final Iterable<BlocStatusType> status;
  @override
  final String message;
  @override
  final MessageType messageType;

  final FormString name;
  final FormString phoneNumber;
  final DialCode dialCode;
  final FormString otp;

  final String verificationId;

  @override
  List<Object> get props => [ authStatus, status, message, messageType, name, phoneNumber, dialCode, otp, verificationId, ];

  @override
  List<FormzInput> get inputs => [ name, phoneNumber, otp ];

  // -----------------------------------------------------
  const FBPhoneAuthState({
    this.authStatus   = AuthStatusType.authUnauthenticated,
    this.status       = const <BlocStatusType>{BlocStatusType.initial},
    this.message      = '',
    this.messageType  = MessageType.info,
    this.name         = const FormString.pure(),
    this.phoneNumber  = const FormString.pure( minLength: 8 ),
    this.dialCode     = const DialCode(name: 'United Kingdom', code: 'GB', dialCode: '+44'),
    this.otp          = const FormString.pure(minLength: 6),
    this.verificationId = '',
  });

  // -----------------------------------------------------
  @override
  FBPhoneAuthState copyWith({
    AuthStatusType? authStatus,
    Set<BlocStatusType>? status,
    String? message,
    MessageType? messageType,
    FormString? name,
    FormString? phoneNumber,
    FormString? otp,
    DialCode? dialCode,
    String? verificationId,
  }) {
    return FBPhoneAuthState(
      authStatus     : authStatus     ?? this.authStatus,
      status         : updateStatus(status) ?? this.status,
      message        : message        ?? this.message,
      messageType    : messageType    ?? this.messageType,
      name           : name           ?? this.name,
      phoneNumber    : phoneNumber    ?? this.phoneNumber,
      dialCode       : dialCode       ?? this.dialCode,
      otp            : otp            ?? this.otp,
      verificationId : verificationId ?? this.verificationId,
    );
  }
  
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~