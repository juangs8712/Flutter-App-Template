import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';


import 'presentation/app_router/app_router.dart';

import 'presentation/features/auth/presentation/bloc/auth_bloc/auth_bloc.dart';
import 'presentation/i18n/generated/l10n.dart';
import 'presentation/shared/blocs/localization/localization_bloc.dart';
import 'presentation/shared/state_management/bloc_message_handling/message_handling.dart';
import 'presentation/shared/theme/app_theme.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authBloc = context.read<AuthBloc>();
    final router = AppRouter([authBloc.stream]).router;

    return MultiBlocListener(
      listeners: [
        // crear listener para el manejo global de mensajes y errores
        createMessageListener<AuthBloc, AuthState>(),
      ],
      child: BlocBuilder<LocalizationBloc, LocalizationState>(
        builder: (context, state) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            title: 'Wein Card',
            theme: const AppTheme().getTheme(),
            routerConfig: router,
            locale: state.locale,
            supportedLocales: AppL10n.delegate.supportedLocales,
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              AppL10n.delegate,
            ],
            scrollBehavior: const MaterialScrollBehavior().copyWith(
              dragDevices: {
                PointerDeviceKind.mouse,
                PointerDeviceKind.touch,
                PointerDeviceKind.stylus,
                PointerDeviceKind.trackpad,
                PointerDeviceKind.unknown,
              },
            ),
          );
        },
      ),
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~