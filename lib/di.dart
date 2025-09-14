import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import 'domain/repositories/network_repository.dart';
import 'domain/repositories/settings_repository.dart';

import 'infrastructure/repositories/settings_repository_impl.dart';
import 'infrastructure/services/http_service.dart';

import 'presentation/features/auth/domain/repositories/auth_repository.dart';
import 'presentation/features/auth/domain/usecases/sign_in_with_email_and_password.dart';
import 'presentation/features/auth/domain/usecases/sign_in_with_phone_number.dart';
import 'presentation/features/auth/domain/usecases/sign_up_with_email_and_password.dart';
import 'presentation/features/auth/domain/usecases/verify_phone_number_otp.dart';
import 'presentation/features/auth/infrastructure/datasources/auth_datasource.dart';
import 'presentation/features/auth/infrastructure/datasources/email_auth_datasource.dart';
import 'presentation/features/auth/infrastructure/datasources/fb_phone_auth_datasource.dart';
import 'presentation/features/auth/infrastructure/repositories/auth_repository_impl.dart';
import 'presentation/features/auth/presentation/bloc/auth_bloc/auth_bloc.dart';
import 'presentation/shared/blocs/localization/localization_bloc.dart';
import 'presentation/shared/blocs/localization/navigation_var/navigation_bar_cubit.dart';

final GetIt getIt = GetIt.instance;
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
MultiBlocProvider dependencyInjection( Widget child) {


  final SettingsRepository settingsRepository = SettingsRepositoryImpl();
  final NetworkRepository networkRepository = HttpService();

  final AuthDataSource        authDataSource      = RemoteAuthDataSource(networkRepository, settingsRepository);
  final EmailAuthDataSource   emailAuthDataSource = RemoteEmailAuthDataSource(networkRepository, settingsRepository);
  final FBPhoneAuthDataSource phoneAuthDataSource = RemotePhoneAuthDataSource(settingsRepository);

  final AuthRepository authRepository = AuthRepositoryImpl(
    authDataSource,
    emailAuthDataSource,
    phoneAuthDataSource
  );

  // REMOVER
  // settingsRepository.delete(AppConst.firstRun);

  getIt.registerLazySingleton<AuthBloc>(() => AuthBloc(getIt<AuthRepository>()));

  networkRepository.onGetAccessToken     = authRepository.getAccessToken;
  networkRepository.onRevalidateToken    = authRepository.revalidateToken;
  networkRepository.onUnauthorizedLogout = () => getIt<AuthBloc>().add(const OnLogout());

  getIt.registerSingleton<NetworkRepository>(networkRepository);
  getIt.registerSingleton<AuthRepository>(authRepository);
  getIt.registerSingleton<SettingsRepository>(settingsRepository);

  // registrar los casos de uso para la autenticación
  getIt.registerSingleton<SignInWithEmailAndPassword>(SignInWithEmailAndPassword(getIt<AuthRepository>()));
  getIt.registerSingleton<SignInWithPhoneNumber>(SignInWithPhoneNumber(getIt<AuthRepository>()));
  getIt.registerSingleton<SignUpWithEmailAndPassword>(SignUpWithEmailAndPassword(getIt<AuthRepository>()));
  getIt.registerSingleton<VerifyPhoneNumberOTP>(VerifyPhoneNumberOTP(getIt<AuthRepository>()));

  // ****************************************************
  // *** NOTA para EmailAuthBloc y PhoneAuthBloc ***
  // ****************************************************
  // El EmailAuthBloc y PhoneAuthBloc se proveen en el AuthLayout ya que solo se utilizan
  // para autenticacion y registro, no cumplen un rol en la logica de la aplicacion, por lo que no
  // tiene sentido proveerlos a nivel global
  return MultiBlocProvider(
    providers: [
      // LocalizationBloc
      BlocProvider( create: (context) => LocalizationBloc(getIt<SettingsRepository>()) ),

      // AuthBloc
      BlocProvider( create: (context) =>  getIt<AuthBloc>() ),

      // NavigationBarCubit
      BlocProvider( create: (context) => NavigationBarCubit() ),
    ],
    
    child: child,
  );
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~