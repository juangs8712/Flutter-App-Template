import 'package:dartz/dartz.dart';


import '../../../../../core/errors/bad_request_exception.dart';
import '../../../../../core/usecases/usecase.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class SignInWithPhoneNumber implements UseCase<UserEntity, SignInPhoneParams> {
  final AuthRepository authRepository;

  const SignInWithPhoneNumber(this.authRepository);
  // -----------------------------------------------------
  @override
  Future<Either<BadRequestException, UserEntity>> call(SignInPhoneParams params) async {
    return await authRepository.signInWithPhoneNumber(
      phoneNumber: params.phoneNumber,
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class SignInPhoneParams {
  final String phoneNumber;

  SignInPhoneParams({
    required this.phoneNumber,
  });
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
