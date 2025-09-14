
import 'package:dartz/dartz.dart';


import '../../../../../core/errors/bad_request_exception.dart';
import '../../domain/entities/auth_method.dart';
import '../../domain/entities/auth_response_entity.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_datasource.dart';
import '../datasources/email_auth_datasource.dart';
import '../datasources/fb_phone_auth_datasource.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class AuthRepositoryImpl implements AuthRepository {
  final AuthDataSource authDataSource;
  final EmailAuthDataSource emailAuthDataSource;
  final FBPhoneAuthDataSource phoneAuthDataSource;

  AuthRepositoryImpl(this.authDataSource, this.emailAuthDataSource, this.phoneAuthDataSource);
  // -----------------------------------------------------
  @override
  Future<Either<BadRequestException, AuthResponseEntity>> signInWithEmailAndPassword({required String email, required String password}) {
    return emailAuthDataSource.signInWithEmailAndPassword(email: email, password: password);
  }
  // -----------------------------------------------------
  @override
  Future<Either<BadRequestException, UserEntity>> signInWithPhoneNumber({required String phoneNumber}) {
    return phoneAuthDataSource.signInWithPhoneNumber(phoneNumber);
  }
  // -----------------------------------------------------
  @override
  Future<Either<BadRequestException, bool>> signOut(AuthMethod authMethod) {
    return authDataSource.signOut(authMethod);
  }
  // -----------------------------------------------------
  @override
  Future<Either<BadRequestException, UserEntity>> signUpWithEmailAndPassword({required String email, required String password}) {
    return emailAuthDataSource.signUpWithEmailAndPassword(email: email, password: password);
  }
  // -----------------------------------------------------
  @override
  Future<Either<BadRequestException, UserEntity>> verifyPhoneNumberOTP({required String verificationId, required String otp}) {
    return phoneAuthDataSource.verifyPhoneNumberOTP(verificationId, otp);
  }
  // -----------------------------------------------------
  @override
  Future<String> getAccessToken() {
    return authDataSource.getAccessToken();
  }
  // -----------------------------------------------------
  @override
  Future<String> getRefreshToken() {
    return authDataSource.getRefreshToken();
  }
  // -----------------------------------------------------
  @override
  Future<AuthResponseEntity> revalidateToken() {
    return authDataSource.revalidateToken();
  }
  // -----------------------------------------------------
  @override
  Future<bool> validateJwt() {
    return authDataSource.validateJwt();
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~