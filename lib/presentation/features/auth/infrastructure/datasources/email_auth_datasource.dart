import 'package:dartz/dartz.dart';

import '../../../../../core/utilities/app_const.dart';
import '../../../../../domain/repositories/network_repository.dart';
import '../../../../../domain/repositories/settings_repository.dart';
import '../../domain/entities/auth_response_entity.dart';
import '../../domain/entities/user_entity.dart';

/// DataSource para autenticación y registro por email.
abstract class EmailAuthDataSource {
  
  // -----------------------------------------------------
  /// Inicia sesión con email y contraseña.
  ///
  /// Retorna un `Either` con un `BadRequestException` si la operación falla
  /// o un `UserEntity` si es exitosa.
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
}

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class RemoteEmailAuthDataSource with HandleBadRequestMixin, HandleExceptionMixin implements EmailAuthDataSource {
  final NetworkRepository networkRepository;
  final SettingsRepository settingsRepository;

  RemoteEmailAuthDataSource(this.networkRepository, this.settingsRepository);

  // -----------------------------------------------------
  @override
  Future<Either<BadRequestException, AuthResponseEntity>> signInWithEmailAndPassword({required String email, required String password}) async {
    try {
      settingsRepository.save(AppConst.accessToken, 'access_token');
      settingsRepository.save(AppConst.refreshToken, 'refresh_token');
      const user = AuthResponseEntity(
        accessToken: 'access_token',
        refreshToken: 'refresh_token',
      );
      return const Right(user);
    } catch (e) {
      return Left(handleException(e));
    }
  }

  // -----------------------------------------------------
  @override
  Future<Either<BadRequestException, UserEntity>> signUpWithEmailAndPassword({required String email, required String password}) async {
    try {
      settingsRepository.save(AppConst.accessToken, 'access_token');
      settingsRepository.save(AppConst.refreshToken, 'refresh_token');
      final user = UserEntity(
        id: 'user_id',
        email: email,
        name: 'John Doe'
      );
      return Right(user);
    } catch (e) {
      return Left(handleException(e));
    }
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~