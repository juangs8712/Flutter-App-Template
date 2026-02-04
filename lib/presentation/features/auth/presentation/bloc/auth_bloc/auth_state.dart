part of 'auth_bloc.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
final 
class AuthState extends Equatable with AuthStatusMixin, BlocStatusMixin, MessageStateMixin {
  @override
  final AuthStatusType authStatus;
  @override
  final Iterable<BlocStatusType> status;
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
    this.status = const <BlocStatusType>{BlocStatusType.initial},
    this.message = '',
    this.messageType = MessageType.info,
    this.authMethod  = AuthMethod.firebase,
  });

  // -----------------------------------------------------
  @override
  AuthState copyWith({
    AuthStatusType? authStatus,
    Set<BlocStatusType>? status,
    String? message,
    MessageType? messageType,
    AuthMethod? authMethod,
  }) {
    return AuthState(
      authStatus  : authStatus  ?? this.authStatus,
      status      : updateStatus(status) ?? this.status,
      message     : message     ?? this.message,
      messageType : messageType ?? this.messageType,
      authMethod  : authMethod  ?? this.authMethod,
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~