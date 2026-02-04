import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app_router/app_router.dart';
import '../../../../i18n/generated/l10n.dart';
import '../../../../shared/widgets/logo.dart';
import '../../../../shared/widgets/simple_card.dart';


// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class ForgotPasswordView extends StatelessWidget {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final l10n = AppL10n.of(context);

    return Center(
      child: SizedBox(
        width: 500,
        child: SimpleCard(
          margin: const EdgeInsets.all(20),
          child: Form(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              physics: const BouncingScrollPhysics(),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 20,
                children: [
                  const Logo(),
                  // const SizedBox(height: 20),

                  Center(
                    child: Text(
                      l10n.login_forgot_password,
                      style: textTheme.titleLarge,
                    ),
                  ),

                  Center(
                    child: Text(
                      l10n.login_enter_credentials,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  
                  TextFormField(
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      hintText: 'john@doe.com',
                      labelText: l10n.login_email,
                    ),
                    onChanged: (value) {},
                    onFieldSubmitted: (value) {},
                  ),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      label: Text( l10n.login_send_reset_link ),
                      icon: Icon(Icons.send, color: theme.primaryColorLight),
                      style: ElevatedButton.styleFrom(
                        foregroundColor: theme.primaryColorLight,
                      ),
                      onPressed: () {},
                    ),
                  ),
                  
                  // regresar al login
                  Center(
                    child: TextButton(
                      onPressed: () => context.go(AppRouter.loginWithEmail.fullPath),
                      child: Text(
                        l10n.login_sign_in,
                        style: textTheme.titleSmall?.copyWith(color: theme.colorScheme.onPrimaryContainer),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~