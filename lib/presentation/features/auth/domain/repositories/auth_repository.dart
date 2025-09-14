import 'package:dartz/dartz.dart';

import '../../../../../core/errors/errors.dart';
import '../entities/auth_method.dart';
import '../entities/auth_response_entity.dart';
import '../entities/user_entity.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
abstract class AuthRepository {
  // -----------------------------------------------------
  /// Inicia sesión con email y contraseña.
  ///
  /// Retorna un `Either` con un `BadRequestException` si la operación falla
  /// o un `AuthResponseEntity` si es exitosa.
  Future<Either<BadRequestException, AuthResponseEntity>> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  // -----------------------------------------------------
  /// Registra un nuevo usuario con email y contraseña.
  ///
  /// Retorna un `Either` con un `BadRequestException` si la operación falla
  /// o un `UserEntity` si es exitosa.
  Future<Either<BadRequestException, UserEntity>> signUpWithEmailAndPassword({
    required String email,
    required String password,
  });
  // -----------------------------------------------------
  /// Inicia el proceso de autenticación con número de teléfono.
  ///
  /// Retorna un `Either` con un `BadRequestException` si la operación falla
  /// o un `UserEntity` si es exitosa.
  Future<Either<BadRequestException, UserEntity>> signInWithPhoneNumber({
    required String phoneNumber,
  });

  // -----------------------------------------------------
  /// Verifica el código de un solo uso (OTP) enviado al teléfono.
  ///
  /// Retorna un `Either` con un `BadRequestException` si la operación falla
  /// o un `UserEntity` si es exitosa.
  Future<Either<BadRequestException, UserEntity>> verifyPhoneNumberOTP({
    required String verificationId,
    required String otp,
  });
  // -----------------------------------------------------
  /// Cierra la sesión del usuario actual.
  Future<Either<BadRequestException, bool>> signOut( AuthMethod authMethod);
  // -----------------------------------------------------
  Future<bool> validateJwt();
  Future<AuthResponseEntity> revalidateToken();
  Future<String> getAccessToken();
  Future<String> getRefreshToken();
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~