import 'package:dartz/dartz.dart';
import 'package:template_app/core/utilities/app_const.dart';


import '../../../../../core/errors/bad_request_exception.dart';
import '../../../../../domain/repositories/settings_repository.dart';
import '../../domain/entities/user_entity.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// DataSource para autenticación y registro por teléfono utilizando Firebase.
abstract class FBPhoneAuthDataSource {
  Future<Either<BadRequestException, UserEntity>> signInWithPhoneNumber(String phone);
  Future<Either<BadRequestException, UserEntity>> verifyPhoneNumberOTP(String phone, String smsCode);
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class RemotePhoneAuthDataSource implements FBPhoneAuthDataSource {
  final SettingsRepository _settingsRepository;

  RemotePhoneAuthDataSource(this._settingsRepository);
  // -----------------------------------------------------
  @override
  Future<Either<BadRequestException, UserEntity>> signInWithPhoneNumber(String phone) async{
    return const Right(UserEntity(
      id: '123',
      name: 'John Doe',
      email: 'john.doe@example.com',
    ));
  }
  // -----------------------------------------------------
  @override
  Future<Either<BadRequestException, UserEntity>> verifyPhoneNumberOTP(String phone, String smsCode) async{
    _settingsRepository.save(AppConst.accessToken, 'accessToken');
    _settingsRepository.save(AppConst.refreshToken, 'refreshToken');
    return const Right(UserEntity(
      id: '123',
      name: 'John Doe',
      email: 'john.doe@example.com',
    ));
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~