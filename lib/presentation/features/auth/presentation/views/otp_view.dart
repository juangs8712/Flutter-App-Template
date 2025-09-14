import 'package:flutter/material.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:pinput/pinput.dart';
import 'package:smart_auth/smart_auth.dart';

import '../../../../i18n/generated/l10n.dart';
import '../../../../shared/widgets/logo.dart';
import '../../../../shared/widgets/simple_card.dart';
import '../bloc/fb_phone_auth_bloc/fb_phone_auth_bloc.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class OtpView extends StatefulWidget {
  const OtpView({super.key});

  @override
  State<OtpView> createState() => _OtpViewState();
}

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _OtpViewState extends State<OtpView> {
  late final SmsRetriever smsRetriever;
  late final TextEditingController pinController;
  late final FocusNode focusNode;
  late final GlobalKey<FormState> formKey;

  @override
  void initState() {
    super.initState();
    // On web, disable the browser's context menu since this example uses a custom
    // Flutter-rendered context menu.
    if (kIsWeb) {
      BrowserContextMenu.disableContextMenu();
    }
    formKey = GlobalKey<FormState>();
    pinController = TextEditingController();
    focusNode = FocusNode();

    /// In case you need an SMS autofill feature
    smsRetriever = SmsRetrieverImpl(SmartAuth.instance);
  }

  // -----------------------------------------------------
  @override
  void dispose() {
    if (kIsWeb) {
      BrowserContextMenu.enableContextMenu();
    }
    pinController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  // -----------------------------------------------------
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

    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: TextStyle(fontSize: 22, color: theme.primaryColorDark),
      decoration: BoxDecoration(
        color: theme.primaryColorLight,
        borderRadius: BorderRadius.circular(7),
        // border: Border.all(color: borderColor),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        border: Border.all(color: theme.primaryColor.withAlpha(100)),
      ),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      focusNode.requestFocus();
    });

    return BlocBuilder<FBPhoneAuthBloc, FBPhoneAuthState>(
      builder: (context, state) {
        return Center(
          child: SizedBox(
            width: 500,
            child: SimpleCard(
              margin: const EdgeInsets.all(20),
              child: Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 20,
                    children: [
                      // Logo
                      const Align(alignment: Alignment.topLeft, child: Logo()),
                  
                      // Sign in with phone
                      Text(
                        l10n.login_signin_with_phone,
                        style: textTheme.titleLarge,
                      ),
                  
                      Center(
                        child: Text(
                          l10n.otp_enter_code,
                          textAlign: TextAlign.center,
                        ),
                      ),
                  
                      // OTP input
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: Pinput(
                          length: 6,
                          smsRetriever: smsRetriever,
                          controller: pinController,
                          focusNode: focusNode,
                          defaultPinTheme: defaultPinTheme,
                          focusedPinTheme: focusedPinTheme,
                          separatorBuilder: (index) => const SizedBox(width: 8),
                          hapticFeedbackType: HapticFeedbackType.lightImpact,
                          onCompleted: (pin) => debugPrint('onCompleted: $pin'),
                          onChanged: (value)=>phoneAuthBloc.add(
                            OnUpdateFormFields(otp: value),
                          ),
                          onSubmitted: ( state.isNotLoading && state.otp.isValid)
                            ? (value) => phoneAuthBloc.add(const OnValidateOTP())
                            : null,
                          cursor: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 1,
                                height: 22,
                                color: theme.primaryColor,
                              ),
                            ],
                          ),
                          errorPinTheme: defaultPinTheme.copyBorderWith(
                            border: Border.all(color: Colors.redAccent),
                          ),
                        ),
                      ),
                      const SizedBox(height: 0),
                  
                      // Verify code
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: ( state.isNotLoading && state.otp.isValid)
                            ? () => phoneAuthBloc.add(const OnValidateOTP())
                            : null,
                          child: Text(l10n.otp_verify_code),
                        ),
                      ),
                  
                      // Resend code
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: ()=> phoneAuthBloc.add(const OnSentSmsRequest()),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: theme.primaryColorLight,
                            foregroundColor: theme.primaryColorDark,
                          ),
                          child: Text(l10n.otp_resend_code),
                        ),
                      ),
                      // const Divider(),
                  
                      // iniciar sesion con email
                      /*
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () =>
                              context.go(AppRouter.loginWithEmail.route),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: theme.primaryColorDark,
                          ),
                          child: Text(l10n.login_signin_with_email),
                        ),
                      ),
                      */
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
/// You, as a developer should implement this interface.
/// You can use any package to retrieve the SMS code. in this example we are using SmartAuth
class SmsRetrieverImpl implements SmsRetriever {
  const SmsRetrieverImpl(this.smartAuth);

  final SmartAuth smartAuth;

  @override
  Future<void> dispose() {
    return smartAuth.removeSmsRetrieverApiListener();
  }

  @override
  Future<String?> getSmsCode() async {
    final signature = await smartAuth.getAppSignature();
    debugPrint('App Signature: $signature');
    final res = await smartAuth.getSmsWithRetrieverApi();
    if (res.hasData) {
      return res.data!.code;
    }
    return null;
  }

  @override
  bool get listenForMultipleSms => false;
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~