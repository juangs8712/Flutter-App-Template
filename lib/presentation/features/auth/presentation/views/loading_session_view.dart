import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';


import '../../../../../core/utilities/app_const.dart';
import '../../../../../di.dart';
import '../../../../../domain/repositories/settings_repository.dart';
import '../../../../app_router/app_router.dart';
import '../../../../i18n/generated/l10n.dart';
import '../bloc/auth_bloc/auth_bloc.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class LoadingSessionView extends StatelessWidget {
  const LoadingSessionView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final settingsRepository = getIt<SettingsRepository>();
      final firstRun = settingsRepository.get(AppConst.firstRun) ?? true;
      if ( firstRun ) {
        context.go( AppRouter.onboarding.fullPath );
      } else {
        context.read<AuthBloc>().add(const OnValidateJwt());
      }
    });
    
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        // if ( state.isAuthAuthenticated ) context.go( AppRouter.home.route );
        // if ( state.isAuthLogin ) context.read<FBPhoneAuthBloc>().add(const OnValidatePhoneAuthentication());
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox( width: double.infinity ),

            Text(
              'App Template',
              style: textTheme.displayLarge?.copyWith(
                  // color: theme.primaryColor,
                  fontWeight: FontWeight.w400,
              ),
            ),
            
            const SizedBox( height: 30 ),

            // Loading your session...
            Text(
              l10n.login_validating_jwt,
              style: textTheme.headlineSmall?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w400,
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric( vertical: 20),
              child: SizedBox(
                width: 300,
                child: LinearProgressIndicator(minHeight: 1,),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~