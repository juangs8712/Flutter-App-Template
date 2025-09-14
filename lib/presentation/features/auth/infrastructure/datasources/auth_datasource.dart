import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../../core/utilities/app_const.dart';
import '../../../../../domain/repositories/network_repository.dart';
import '../../../../../domain/repositories/settings_repository.dart';
import '../../domain/entities/auth_method.dart';
import '../../domain/entities/auth_response_entity.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// DataSource for authentication related operations.
abstract class AuthDataSource {
  Future<AuthResponseEntity> revalidateToken();
  Future<Either<BadRequestException, bool>> signOut(AuthMethod authMethod);
  Future<bool> validateJwt();
  Future<String> getAccessToken();
  Future<String> getRefreshToken();
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class RemoteAuthDataSource implements AuthDataSource {
  final NetworkRepository networkRepository;
  final SettingsRepository settingsRepository;

  RemoteAuthDataSource(this.networkRepository, this.settingsRepository);

  @override
  Future<AuthResponseEntity> revalidateToken() {
    throw UnimplementedError();
  }
  // -----------------------------------------------------
  @override
  Future<Either<BadRequestException, bool>> signOut(AuthMethod authMethod) async {
    settingsRepository.delete(AppConst.accessToken);
    settingsRepository.delete(AppConst.refreshToken);
    if ( authMethod.isFirebase ) {
      await FirebaseAuth.instance.signOut();
    }
    return const Right(true);
  }
  // -----------------------------------------------------
  @override
  Future<String> getAccessToken() async{
    return settingsRepository.get<String>(AppConst.accessToken, defaultValue: '') as String;
  }
  // -----------------------------------------------------
  @override
  Future<String> getRefreshToken() async {
    return settingsRepository.get<String>(AppConst.refreshToken, defaultValue: '') as String;
  }
  // -----------------------------------------------------
  @override
  Future<bool> validateJwt() async {
    try {
      final accessToken = settingsRepository.get<String>(AppConst.accessToken, defaultValue: '') as String;
      if (accessToken.isEmpty) {
        return false;
      }
      return true;
    } catch (e) {
      return false;
    }
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~