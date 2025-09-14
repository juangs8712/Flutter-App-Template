import 'package:dartz/dartz.dart';


import '../../../../../core/errors/errors.dart';
import '../../../../../core/usecases/usecase.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class VerifyPhoneNumberOTP implements UseCase<UserEntity, VerifyPhoneOTPParams> {
  final AuthRepository authRepository;

  VerifyPhoneNumberOTP(this.authRepository);

  @override
  Future<Either<BadRequestException, UserEntity>> call(VerifyPhoneOTPParams params) async {
    return await authRepository.verifyPhoneNumberOTP(
      verificationId: params.verificationId,
      otp: params.otp,
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class VerifyPhoneOTPParams {
  final String verificationId;
  final String otp;

  VerifyPhoneOTPParams({
    required this.verificationId,
    required this.otp,
  });
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~