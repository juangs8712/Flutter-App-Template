import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';



import '../../../../app_router/app_router.dart';
import '../../../../i18n/generated/l10n.dart';
import '../../../../shared/geodata/geodata.dart';
import '../../../../shared/widgets/logo.dart';
import '../../../../shared/widgets/simple_card.dart';

import '../bloc/fb_phone_auth_bloc/fb_phone_auth_bloc.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class RegisterWithPhoneView extends StatelessWidget {
  const RegisterWithPhoneView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final phoneAuthBloc = context.read<FBPhoneAuthBloc>();

    return BlocBuilder<FBPhoneAuthBloc, FBPhoneAuthState>(
      builder: (context, state) {
        return Align(
          child: SizedBox(
            width: 500,
            child: SimpleCard(
              margin: const EdgeInsets.all(20),
              child: Form(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    spacing: 20,
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // logo
                      const Logo(),

                      // Titulo de la vista
                      Center(
                        child: Text(
                          l10n.register_with_phone,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),

                      Text(l10n.register_fill_details),

                      // Full Name
                      TextFormField(
                        initialValue: state.name.value,
                        decoration: InputDecoration(
                          labelText: l10n.register_full_name,
                          hintText: l10n.register_your_full_name,
                          errorText: state.name.errorText,
                          prefixIcon: const Icon(
                            Icons.person,
                            color: Colors.grey,
                          ),
                        ),
                        onChanged: (value) => phoneAuthBloc.add( OnUpdateFormFields(name: value)),
                      ),

                      // DialCode and Phone Number
                      DialCodePicker(
                        initialValue: state.phoneNumber.value,
                        initialDialCode: const DialCode(
                          name: 'United Kingdom',
                          code: 'GB',
                          dialCode: '+44',
                        ),
                        labelText: l10n.register_phone_number,
                        errorText: state.phoneNumber.errorText,
                        onChanged: (value) => phoneAuthBloc.add(OnUpdateFormFields(phoneNumber: value)),
                        onChangedDialCode: (dialCode) => phoneAuthBloc.add(OnUpdateFormFields(dialCode: dialCode)),
                      ),

                      // Register Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: state.isValid ? () {} : null,
                          child: Text(l10n.register_send_verification),
                        ),
                      ),

                      const Divider(),

                      // Register with email Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () => context.go(AppRouter.registerWithEmail.fullPath),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: theme.primaryColorDark,
                            foregroundColor: theme.primaryColorLight,
                          ),
                          label: Text(l10n.register_with_email),
                          icon: Icon(
                            Icons.email_outlined,
                            color: theme.primaryColorLight,
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),

                      // Sign in with phone
                      Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(l10n.register_already_registered),
                            TextButton(
                              style: TextButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 5,
                                ),
                                minimumSize: const Size(100, 20),
                              ),
                              child: Text(
                                l10n.register_sign_in_with_phone,
                                style: textTheme.titleSmall?.copyWith(
                                  color: theme.colorScheme.onPrimaryContainer,
                                ),
                              ),
                              onPressed: () =>
                                  context.go(AppRouter.loginWithPhone.fullPath),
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
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~