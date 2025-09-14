import 'package:dartz/dartz.dart';

import '../../../../../core/errors/bad_request_exception.dart';
import '../../../../../core/usecases/usecase.dart';
import '../entities/auth_response_entity.dart';
import '../repositories/auth_repository.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class SignInWithEmailAndPassword implements UseCase<AuthResponseEntity, LoginEmailParams> {
  final AuthRepository authRepository;

  SignInWithEmailAndPassword(this.authRepository);

  @override
  Future<Either<BadRequestException, AuthResponseEntity>> call(LoginEmailParams params) async {
    return await authRepository.signInWithEmailAndPassword(
      email: params.email,
      password: params.password,
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// Clase para encapsular los parámetros del UseCase
class LoginEmailParams {
  final String email;
  final String password;

  LoginEmailParams({
    required this.email,
    required this.password,
  });
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~