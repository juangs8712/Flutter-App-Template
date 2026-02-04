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
class LoginWithEmailView extends StatefulWidget{
  const LoginWithEmailView({super.key});

  @override
  State<LoginWithEmailView> createState() => _LoginWithEmailViewState();
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _LoginWithEmailViewState extends State<LoginWithEmailView> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // -----------------------------------------------------
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
  // -----------------------------------------------------
  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final EmailAuthBloc emailAuthBloc;
    
    try {
      emailAuthBloc = context.read<EmailAuthBloc>();
    } catch (e) {
      return const SizedBox.shrink();
    }

    return BlocBuilder<EmailAuthBloc, EmailAuthState>(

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

                      // Sign in
                      Center(
                        child: Text(
                          l10n.login_sign_in,
                          style: textTheme.titleLarge,
                        ),
                      ),

                      // Enter your credentials to access your account
                      Center(
                        child: Text(
                          l10n.login_enter_credentials,
                          textAlign: TextAlign.center,
                        ),
                      ),
                              
                      // email
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        inputFormatters: [ InputFormatterLowercase() ],
                        decoration: InputDecoration(
                          hintText: 'john@doe.com',
                          labelText: l10n.login_email,
                          errorText: state.email.errorText,
                        ),
                        onChanged: (value)=> emailAuthBloc.add( OnUpdateEmailAuthFormFields(email: value) ),
                        onFieldSubmitted: (value){},
                      ),
                              
                      // password
                      PasswordWidget(
                        controller: _passwordController,
                        labelText: l10n.login_password,
                        errorText: state.password.errorText,
                        onChanged: (value)=> emailAuthBloc.add( OnUpdateEmailAuthFormFields(password: value) ),
                        onFieldSubmitted: (value){},
                      ),
                              
                      // boton de iniciar sesion
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          label: Text(l10n.login_sign_in),
                          icon: const Icon(
                            Icons.login_outlined,
                            color: Colors.white,
                          ),
                          onPressed: state.isLoginValid
                            ? ()=> emailAuthBloc.add(const OnLoginWithEmail())
                            : null,
                        ),
                      ),

                      const Divider(),

                      // boton de iniciar sesion con numero de telefono
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          label: Text( l10n.login_signin_with_phone ),
                          icon: const Icon(
                            Icons.phone,
                            color: Colors.white,
                          ),
                          style: _acceptStyle(context),
                          onPressed: ()=> context.push( AppRouter.loginWithPhone.fullPath ),
                        ),
                      ),
                      const SizedBox(),
                                   
                      // enlace a la pagina de registro
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            physics: const BouncingScrollPhysics(),
                            child: Row(
                              spacing: 10,
                              children: [
                                Text( l10n.login_have_no_account ),
                                TextButton(
                                  child: Text(
                                    l10n.login_register_here,
                                    style: textTheme.titleSmall?.copyWith(color: theme.colorScheme.onPrimaryContainer),
                                  ),
                                  onPressed: () {
                                    _emailController.text = '';
                                    _passwordController.text = '';
                                    context.read<EmailAuthBloc>().add(const OnResetFormFields());
                                    context.push( AppRouter.registerWithEmail.fullPath );
                                  },
                                )
                              ],
                            ),
                          ),
                          
                          // Forgot password link
                          Center(
                            child: TextButton(
                              onPressed: () => context.go(AppRouter.forgotPassword.fullPath),
                              child: Text( 
                                l10n.login_forgot_password,
                                style: textTheme.titleSmall?.copyWith(color: theme.colorScheme.onPrimaryContainer),
                              )
                            ),
                          ),
                        ],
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
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~