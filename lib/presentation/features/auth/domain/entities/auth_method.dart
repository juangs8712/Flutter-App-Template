
// -----------------------------------------------------
enum AuthMethod {
  firebase,
  emailAndPassword;

  bool get isFirebase         => this == AuthMethod.firebase;
  bool get isEmailAndPassword => this == AuthMethod.emailAndPassword;
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~