
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
abstract class AuthStatus with AuthStatusMixin {
  @override
  final AuthStatusType authStatus;
  
  const AuthStatus({ required this.authStatus });
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
enum AuthStatusType {
  authValidatingJWT,
  authLogin,
  authValidatingPhone,
  authUnauthenticated,
  authAuthenticated,
  authRegistered;

  bool get isAuthValidatingJWT   => this == AuthStatusType.authValidatingJWT;
  bool get isAuthLogin           => this == AuthStatusType.authLogin;
  bool get isAuthValidatingPhone => this == AuthStatusType.authValidatingPhone;
  bool get isAuthUnauthenticated => this == AuthStatusType.authUnauthenticated;
  bool get isAuthAuthenticated   => this == AuthStatusType.authAuthenticated;
  bool get isAuthRegistered      => this == AuthStatusType.authRegistered;
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
mixin AuthStatusMixin{
  AuthStatusType get authStatus;

  bool get isAuthValidatingJWT   => authStatus == AuthStatusType.authValidatingJWT;
  bool get isAuthLogin           => authStatus == AuthStatusType.authLogin;
  bool get isAuthValidatingPhone => authStatus == AuthStatusType.authValidatingPhone;
  bool get isAuthUnauthenticated => authStatus == AuthStatusType.authUnauthenticated;
  bool get isAuthAuthenticated   => authStatus == AuthStatusType.authAuthenticated;
  bool get isAuthRegistered      => authStatus == AuthStatusType.authRegistered;

  bool get isNotAuthValidatingJWT   => authStatus != AuthStatusType.authValidatingJWT;
  bool get isNotAuthLogin           => authStatus != AuthStatusType.authLogin;
  bool get isNotAuthValidatingPhone => authStatus != AuthStatusType.authValidatingPhone;
  bool get isNotAuthUnauthenticated => authStatus != AuthStatusType.authUnauthenticated;
  bool get isNotAuthAuthenticated   => authStatus != AuthStatusType.authAuthenticated;
  bool get isNotAuthRegistered      => authStatus != AuthStatusType.authRegistered;
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~