import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../di.dart';
import '../app_router/app_router.dart';
import '../features/auth/domain/entities/auth_method.dart';
import '../features/auth/domain/usecases/sign_in_with_email_and_password.dart';
import '../features/auth/domain/usecases/sign_up_with_email_and_password.dart';
import '../features/auth/presentation/bloc/auth_bloc/auth_bloc.dart';
import '../features/auth/presentation/bloc/email_auth_bloc/email_auth_bloc.dart';
import '../features/auth/presentation/bloc/fb_phone_auth_bloc/fb_phone_auth_bloc.dart';
import '../i18n/generated/l10n.dart';
import '../shared/blocs/localization/localization_bloc.dart';
import '../shared/geodata/data/country_language.dart';
import '../shared/geodata/presentation/country_flag.dart';
import '../shared/state_management/bloc_message_handling/message_handling.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class AuthLayout extends StatelessWidget {
  final Widget child;

  const AuthLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    // log('AuthLayout Build');
    return MultiBlocProvider(
      providers: [
        // PhoneAuthBloc
        BlocProvider( create: (context) => FBPhoneAuthBloc( )),

        // EmailAuthBloc
        BlocProvider( create: (context) => EmailAuthBloc(
          getIt<SignInWithEmailAndPassword>(),
          getIt<SignUpWithEmailAndPassword>(),
        )),
      ],

      // * Listeners para manejar la autenticacion y los mensajes
      child: MultiBlocListener(
        listeners: [
          // crear listener para escuchar mensajes de EmailAuthBloc y PhoneAuthBloc
          // createMessageListener<EmailAuthBloc, EmailAuthState>(),
          createMessageListener<FBPhoneAuthBloc, FBPhoneAuthState>(),

          // * AuthBloc Listener
          BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              if ( state.isAuthAuthenticated ) context.go( AppRouter.home.fullPath );
              if ( state.isAuthLogin ) context.read<FBPhoneAuthBloc>().add(const OnValidatePhoneAuthentication());
            },
          ),

          // * PhoneAuthBloc Listener
          BlocListener<FBPhoneAuthBloc, FBPhoneAuthState>(
            listenWhen: (previous, current) => previous.authStatus != current.authStatus,
            listener: (context, state) async {
              if ( state.isAuthValidatingPhone ) context.go(AppRouter.otp.fullPath);
              if ( state.isAuthLogin )           context.go(AppRouter.loginWithPhone.fullPath);
              
              if ( state.isAuthAuthenticated ){
                context.read<AuthBloc>().add(const OnSetAuthenticated(AuthMethod.firebase));
                context.go(AppRouter.home.fullPath);
              }
            },
          ),
        ],
        child: Scaffold(
          body: Center(child: child),

          floatingActionButtonLocation: FloatingActionButtonLocation.miniEndTop,
          floatingActionButton: const _LocalizationWidget(),
        ),
      ),
    );
  }
}

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _LocalizationWidget extends StatelessWidget {
  const _LocalizationWidget();

  @override
  Widget build(BuildContext context) {
    final locales = AppL10n.delegate.supportedLocales;
    final dialCodes = CountryLanguages.fromMap(countryLanguageData).dialCodes;

    return BlocBuilder<LocalizationBloc, LocalizationState>(
      builder: (context, state) {
        return PopupMenuButton(
          color: Colors.white,
          itemBuilder: (context) {
            return locales.map((locale) {
              final text =
                  '${locale.languageCode.toUpperCase()} - '
                  '${_getCountryName(dialCodes, locale.countryCode ?? '')}';

              return PopupMenuItem(
                value: locale.languageCode,
                child: Row(
                  spacing: 15,
                  children: [
                    CountryFlag(
                      locale: locale,
                      borderRadius: BorderRadius.circular(4),
                      width: 35,
                    ),
                    Text(text),
                  ],
                ),
                onTap: () => context.read<LocalizationBloc>().add(
                  OnChangeLocale(locale),
                ),
              );
            }).toList();
          },
          initialValue: state.locale?.languageCode ?? 'GB',
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: CountryFlag(
              locale: state.locale ?? const Locale('GB'),
              borderRadius: BorderRadius.circular(4),
              width: 35,
            ),
          ),
        );
      },
    );
  }

  // -----------------------------------------------------
  String _getCountryName(List<DialCode> dialCodes, String countryCode) {
    final dialCode = dialCodes.firstWhere(
      (dialCode) => dialCode.code.toUpperCase() == countryCode.toUpperCase(),
      orElse: () => const DialCode(name: '', code: '', dialCode: ''),
    );

    return dialCode.name;
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~