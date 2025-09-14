import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app_router/app_router.dart';
import '../../../../i18n/generated/l10n.dart';
import '../../../../shared/inputs/inputs.dart';
import '../../../../shared/widgets/logo.dart';
import '../../../../shared/widgets/simple_card.dart';

import '../bloc/email_auth_bloc/email_auth_bloc.dart';
import '../widgets/password_widget.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class RegisterWithEmailView extends StatelessWidget {
  const RegisterWithEmailView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final emailAuthBloc = context.read<EmailAuthBloc>();
    final l10n = AppL10n.of(context);

    return BlocBuilder<EmailAuthBloc, EmailAuthState>(

      builder: (context, state) {

        return Align(
          alignment: Alignment.center,
          child: SizedBox(
            width: 500,
            child: SimpleCard(
              margin: const EdgeInsets.all(20),
              child: Form(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    spacing: 20,
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // logo
                      const Logo(),

                      Center(
                        child: Text(
                          l10n.register_create_account,
                          style: textTheme.titleLarge,
                        ),
                      ),

                      // Nombre
                      TextFormField(
                        decoration: InputDecoration(
                          hintText: 'john doe',
                          labelText: l10n.register_name,
                          errorText: state.name.errorText
                        ),
                        keyboardType: TextInputType.name,
                        onChanged: (value) => emailAuthBloc.add(OnUpdateEmailAuthFormFields( name: value )),
                        // onFieldSubmitted: (value) => registerBloc.add( OnLogin() ),
                      ),

                      // email
                      TextFormField(
                        inputFormatters: [InputFormatterLowercase()],
                        decoration: InputDecoration(
                          hintText: 'john@doe.com',
                          labelText: l10n.register_email,
                          errorText: state.email.errorText
                        ),
                        keyboardType: TextInputType.emailAddress,
                        onChanged: (value) => emailAuthBloc.add(OnUpdateEmailAuthFormFields( email: value )),
                        // onFieldSubmitted: (value) => registerBloc.add( OnLogin() ),
                      ),

                      // password
                      PasswordWidget( 
                        labelText: l10n.register_password,                  
                        errorText: state.password.errorText,  
                        onChanged: (value) => emailAuthBloc.add( OnUpdateEmailAuthFormFields( password:  value )),
                        // onFieldSubmitted: (value) => registerBloc.add( OnLogin() ),
                      ),

                      // confirmar password
                      PasswordWidget(
                        labelText: l10n.register_confirm_password,
                        errorText: state.confirmPassword.errorText,
                        onChanged: (value) => emailAuthBloc.add(OnUpdateEmailAuthFormFields(confirmPassword: value)),
                        // onFieldSubmitted: (value) => registerBloc.add( OnLogin() ),
                      ),

                      // boton de registro
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          label: Text( l10n.register_create_account ),
                          icon: const Icon(
                            Icons.app_registration,
                            color: Colors.white,
                          ),
                          onPressed: (state.status.isLoading || state.isNotValid)
                            ? null
                            : () => emailAuthBloc.add(const OnRegisterWithEmail())
                            // : ()=> registerBloc.add(OnRegister()),
                        ),
                      ),

                      const Divider(),


                      // boton de registro con numero de telefono
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          label: Text( l10n.register_with_phone ),
                          icon: const Icon(
                            Icons.phone,
                            color: Colors.white,
                          ),
                          style: _acceptStyle(context),
                          onPressed: ()=> context.push(AppRouter.registerWithPhone.route),
                        ),
                      ),

                      // enlace a la pagina de login
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        child: Row(
                          children: [
                            Text(l10n.register_already_registered),
                            TextButton(
                              child: Text(
                                l10n.register_sign_in_here,
                                style: textTheme.titleSmall?.copyWith(color: theme.colorScheme.onPrimaryContainer),
                              ),
                              onPressed: () {
                                context.read<EmailAuthBloc>().add(const OnResetFormFields());
                                context.go(AppRouter.loginWithEmail.route);
                              },
                            )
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
    final theme = Theme.of(context);
  
    return ElevatedButton.styleFrom(
      backgroundColor: theme.primaryColorDark,
      foregroundColor: theme.primaryColorLight,
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~