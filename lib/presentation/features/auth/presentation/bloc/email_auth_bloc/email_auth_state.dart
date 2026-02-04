part of 'email_auth_bloc.dart';

const emptyPassword = FormPassword.pure(
  minLength: 3,
  // checkNumber: true,
  // checkUppercase: true,
  // checkLowercase: true,
);
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
final class EmailAuthState extends Equatable with BlocStatusMixin, MessageStateMixin, FormzMixin, AuthStatusMixin {
  
  @override
  final AuthStatusType authStatus;
  @override
  final Iterable<BlocStatusType> status;
  @override
  final String message;
  @override
  final MessageType messageType;

  @override
  List<Object> get props => [authStatus, status, message, messageType, name, email, password, confirmPassword, isLoginValid];

  @override
  List<FormzInput> get inputs => [name, email, password, confirmPassword];

  final FormString name;
  final FormEmail email;
  final FormPassword password;
  final FormPassword confirmPassword;

  final bool isLoginValid;

  // -----------------------------------------------------
  const EmailAuthState({
    this.authStatus      = AuthStatusType.authUnauthenticated,
    this.status          = const <BlocStatusType>{BlocStatusType.initial},
    this.message         = '',
    this.messageType     = MessageType.info,
    this.name            = const FormString.pure(),
    this.email           = const FormEmail.pure(),
    this.password        = emptyPassword,
    this.confirmPassword = emptyPassword,
    this.isLoginValid    = false,
  });
  // -----------------------------------------------------
  @override
  EmailAuthState copyWith({
    AuthStatusType? authStatus,
    Set<BlocStatusType>? status,
    String? message,
    MessageType? messageType,
    FormString? name,
    FormEmail? email,
    FormPassword? password,
    FormPassword? confirmPassword,
    bool? isLoginValid,
  }) {
    return EmailAuthState(
      authStatus      : authStatus      ?? this.authStatus,
      status          : updateStatus(status) ?? this.status,
      message         : message         ?? this.message,
      messageType     : messageType     ?? this.messageType,
      name            : name            ?? this.name,
      email           : email           ?? this.email,
      password        : password        ?? this.password,
      confirmPassword : confirmPassword ?? this.confirmPassword,
      isLoginValid    : isLoginValid    ?? this.isLoginValid,
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~