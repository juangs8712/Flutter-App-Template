part of 'auth_bloc.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
final 
class AuthState extends Equatable with AuthStatusMixin, BlocStatusMixin, MessageStateMixin {
  @override
  final AuthStatusType authStatus;
  @override
  final BlocStatusType status;
  @override
  final String message;
  @override
  final MessageType messageType;

  final AuthMethod authMethod;
  
  @override
  List<Object> get props => [ status, authStatus, message, messageType ];

  // -----------------------------------------------------
  const AuthState({
    this.authStatus = AuthStatusType.authUnauthenticated,
    this.status = BlocStatusType.initial,
    this.message = '',
    this.messageType = MessageType.info,
    this.authMethod  = AuthMethod.firebase,
  });

  // -----------------------------------------------------
  @override
  AuthState copyWith({
    AuthStatusType? authStatus,
    BlocStatusType? status,
    String? message,
    MessageType? messageType,
    AuthMethod? authMethod,
  }) {
    return AuthState(
      authStatus  : authStatus  ?? this.authStatus,
      status      : status      ?? this.status,
      message     : message     ?? this.message,
      messageType : messageType ?? this.messageType,
      authMethod  : authMethod  ?? this.authMethod,
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~