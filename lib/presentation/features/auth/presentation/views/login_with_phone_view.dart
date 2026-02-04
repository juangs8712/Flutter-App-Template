import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';


import '../../../../app_router/app_router.dart';
import '../../../../i18n/generated/l10n.dart';
import '../../../../shared/geodata/geodata.dart';
import '../../../../shared/widgets/logo.dart';
import '../../../../shared/widgets/simple_card.dart';
import '../bloc/fb_phone_auth_bloc/fb_phone_auth_bloc.dart';


// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class LoginWithPhoneView extends StatelessWidget{
  const LoginWithPhoneView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final l10n = AppL10n.of(context);
    final FBPhoneAuthBloc phoneAuthBloc;

    try {
      phoneAuthBloc = context.read<FBPhoneAuthBloc>();
    } catch (e) {
      return const SizedBox.shrink();
    }

    return BlocBuilder<FBPhoneAuthBloc, FBPhoneAuthState>(

      builder: (context, state) {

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
                      // logo
                      const Logo(),
                              
                      Center(
                        child: Text(
                          l10n.login_signin_with_phone,
                          style: textTheme.titleLarge,
                        ),
                      ),

                      Center(
                        child: Text( 
                          l10n.login_enter_your_phone,
                          textAlign: TextAlign.center,
                        ),
                      ),
                              
                      // DialCode and Phone Number
                      DialCodePicker(
                        initialValue: state.phoneNumber.value,
                        initialDialCode: DialCode(name: state.dialCode.code, code: state.dialCode.code, dialCode: state.dialCode.dialCode),
                        labelText: l10n.register_phone_number,
                        errorText: state.phoneNumber.errorText,
                        onChanged: (value) => phoneAuthBloc.add(OnUpdateFormFields(phoneNumber: value)),
                        onChangedDialCode: (dialCode) => phoneAuthBloc.add(OnUpdateFormFields(dialCode: dialCode)),
                      ),
                              
                      // Send code - Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          label: Text(
                            l10n.login_send_code,
                          ),
                          icon: state.isLoading
                              ? const SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: CircularProgressIndicator.adaptive(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(
                                  Icons.check_circle_rounded,
                                  color: Colors.white,
                                ),
                          onPressed: ( state.isNotLoading && state.phoneNumber.isValid)
                              ? () => phoneAuthBloc.add(const OnSentSmsRequest())
                            : null,
                        ),
                      ),

                      const Divider(),

                      // Sign in with Email
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          label: Text( l10n.login_signin_with_email ),
                          icon: const Icon(
                            Icons.email_outlined,
                            color: Colors.white,
                          ),
                          style: _acceptStyle(context),
                          onPressed: () => context.go( AppRouter.loginWithEmail.fullPath ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      // enlace a la pagina de registro con telefono
                      Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text( l10n.login_have_no_account ),
                            TextButton(
                              child: Text(
                                l10n.register_with_phone,
                                style: textTheme.titleSmall?.copyWith(color: theme.colorScheme.onPrimaryContainer),
                              ),
                              onPressed: () => context.go( AppRouter.registerWithPhone.fullPath ),
                            ),
                          ],
                        ),
                      ),

                        
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // -----------------------------------------------------
  ButtonStyle _acceptStyle(BuildContext context) {
    return ElevatedButton.styleFrom(
      backgroundColor: Theme.of(context).primaryColorDark,
      foregroundColor: Theme.of(context).primaryColorLight,
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~