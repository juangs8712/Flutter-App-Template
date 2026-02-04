// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class AppL10n {
  AppL10n();

  static AppL10n? _current;

  static AppL10n get current {
    assert(_current != null,
        'No instance of AppL10n was loaded. Try to initialize the AppL10n delegate before accessing AppL10n.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<AppL10n> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = AppL10n();
      AppL10n._current = instance;

      return instance;
    });
  }

  static AppL10n of(BuildContext context) {
    final instance = AppL10n.maybeOf(context);
    assert(instance != null,
        'No instance of AppL10n present in the widget tree. Did you add AppL10n.delegate in localizationsDelegates?');
    return instance!;
  }

  static AppL10n? maybeOf(BuildContext context) {
    return Localizations.of<AppL10n>(context, AppL10n);
  }

  /// `Email`
  String get login_email {
    return Intl.message(
      'Email',
      name: 'login_email',
      desc: '',
      args: [],
    );
  }

  /// `Enter your credentials to access your account`
  String get login_enter_credentials {
    return Intl.message(
      'Enter your credentials to access your account',
      name: 'login_enter_credentials',
      desc: '',
      args: [],
    );
  }

  /// `Enter your phone number to receive a verification code`
  String get login_enter_your_phone {
    return Intl.message(
      'Enter your phone number to receive a verification code',
      name: 'login_enter_your_phone',
      desc: '',
      args: [],
    );
  }

  /// `Forgot password?`
  String get login_forgot_password {
    return Intl.message(
      'Forgot password?',
      name: 'login_forgot_password',
      desc: '',
      args: [],
    );
  }

  /// `Don't have an account?`
  String get login_have_no_account {
    return Intl.message(
      'Don\'t have an account?',
      name: 'login_have_no_account',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get login_password {
    return Intl.message(
      'Password',
      name: 'login_password',
      desc: '',
      args: [],
    );
  }

  /// `Register here`
  String get login_register_here {
    return Intl.message(
      'Register here',
      name: 'login_register_here',
      desc: '',
      args: [],
    );
  }

  /// `Resend code`
  String get login_resend_code {
    return Intl.message(
      'Resend code',
      name: 'login_resend_code',
      desc: '',
      args: [],
    );
  }

  /// `Send code`
  String get login_send_code {
    return Intl.message(
      'Send code',
      name: 'login_send_code',
      desc: '',
      args: [],
    );
  }

  /// `Send reset link`
  String get login_send_reset_link {
    return Intl.message(
      'Send reset link',
      name: 'login_send_reset_link',
      desc: '',
      args: [],
    );
  }

  /// `Sign in`
  String get login_sign_in {
    return Intl.message(
      'Sign in',
      name: 'login_sign_in',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with email`
  String get login_signin_with_email {
    return Intl.message(
      'Sign in with email',
      name: 'login_signin_with_email',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with phone`
  String get login_signin_with_phone {
    return Intl.message(
      'Sign in with phone',
      name: 'login_signin_with_phone',
      desc: '',
      args: [],
    );
  }

  /// `Loading your session...`
  String get login_validating_jwt {
    return Intl.message(
      'Loading your session...',
      name: 'login_validating_jwt',
      desc: '',
      args: [],
    );
  }

  /// `Log out`
  String get login_logout {
    return Intl.message(
      'Log out',
      name: 'login_logout',
      desc: '',
      args: [],
    );
  }

  /// `Discover`
  String get onboarding1_title {
    return Intl.message(
      'Discover',
      name: 'onboarding1_title',
      desc: '',
      args: [],
    );
  }

  /// `Search tasty offers near you at 1000s of UK restaurants, pizza delivery chains, coffee shops, cinemas, and more.`
  String get onboarding1_description {
    return Intl.message(
      'Search tasty offers near you at 1000s of UK restaurants, pizza delivery chains, coffee shops, cinemas, and more.',
      name: 'onboarding1_description',
      desc: '',
      args: [],
    );
  }

  /// `Our partners`
  String get onboarding2_title {
    return Intl.message(
      'Our partners',
      name: 'onboarding2_title',
      desc: '',
      args: [],
    );
  }

  /// `Save at tons of big-name chains you know and love plus thousands of charming independent restaurants.`
  String get onboarding2_description {
    return Intl.message(
      'Save at tons of big-name chains you know and love plus thousands of charming independent restaurants.',
      name: 'onboarding2_description',
      desc: '',
      args: [],
    );
  }

  /// `Stay in the loop`
  String get onboarding3_title {
    return Intl.message(
      'Stay in the loop',
      name: 'onboarding3_title',
      desc: '',
      args: [],
    );
  }

  /// `Don't miss a thing. Turn on notifications to be one of the first to know about our latest offers.`
  String get onboarding3_description {
    return Intl.message(
      'Don\'t miss a thing. Turn on notifications to be one of the first to know about our latest offers.',
      name: 'onboarding3_description',
      desc: '',
      args: [],
    );
  }

  /// `Your digital card`
  String get onboarding4_title {
    return Intl.message(
      'Your digital card',
      name: 'onboarding4_title',
      desc: '',
      args: [],
    );
  }

  /// `Tap 'Use card' to show your tastecard and save at restaurants, coffee shops and more. Then go ahead and log your savings.`
  String get onboarding4_description {
    return Intl.message(
      'Tap \'Use card\' to show your tastecard and save at restaurants, coffee shops and more. Then go ahead and log your savings.',
      name: 'onboarding4_description',
      desc: '',
      args: [],
    );
  }

  /// `Keep it relevant`
  String get onboarding5_title {
    return Intl.message(
      'Keep it relevant',
      name: 'onboarding5_title',
      desc: '',
      args: [],
    );
  }

  /// `Update your settings to make sure we only show you news and offers that you'll find interesting.`
  String get onboarding5_description {
    return Intl.message(
      'Update your settings to make sure we only show you news and offers that you\'ll find interesting.',
      name: 'onboarding5_description',
      desc: '',
      args: [],
    );
  }

  /// `Verify code`
  String get otp_verify_code {
    return Intl.message(
      'Verify code',
      name: 'otp_verify_code',
      desc: '',
      args: [],
    );
  }

  /// `Resend code`
  String get otp_resend_code {
    return Intl.message(
      'Resend code',
      name: 'otp_resend_code',
      desc: '',
      args: [],
    );
  }

  /// `Enter the verification code sent to your phone`
  String get otp_enter_code {
    return Intl.message(
      'Enter the verification code sent to your phone',
      name: 'otp_enter_code',
      desc: '',
      args: [],
    );
  }

  /// `Create account`
  String get register_create_account {
    return Intl.message(
      'Create account',
      name: 'register_create_account',
      desc: '',
      args: [],
    );
  }

  /// `Name*`
  String get register_name {
    return Intl.message(
      'Name*',
      name: 'register_name',
      desc: '',
      args: [],
    );
  }

  /// `Email*`
  String get register_email {
    return Intl.message(
      'Email*',
      name: 'register_email',
      desc: '',
      args: [],
    );
  }

  /// `Password*`
  String get register_password {
    return Intl.message(
      'Password*',
      name: 'register_password',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password*`
  String get register_confirm_password {
    return Intl.message(
      'Confirm Password*',
      name: 'register_confirm_password',
      desc: '',
      args: [],
    );
  }

  /// `Register with phone`
  String get register_with_phone {
    return Intl.message(
      'Register with phone',
      name: 'register_with_phone',
      desc: '',
      args: [],
    );
  }

  /// `Register with email`
  String get register_with_email {
    return Intl.message(
      'Register with email',
      name: 'register_with_email',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account?`
  String get register_already_registered {
    return Intl.message(
      'Already have an account?',
      name: 'register_already_registered',
      desc: '',
      args: [],
    );
  }

  /// `Sign in here`
  String get register_sign_in_here {
    return Intl.message(
      'Sign in here',
      name: 'register_sign_in_here',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with phone`
  String get register_sign_in_with_phone {
    return Intl.message(
      'Sign in with phone',
      name: 'register_sign_in_with_phone',
      desc: '',
      args: [],
    );
  }

  /// `Fill in your details to create your account with phone number`
  String get register_fill_details {
    return Intl.message(
      'Fill in your details to create your account with phone number',
      name: 'register_fill_details',
      desc: '',
      args: [],
    );
  }

  /// `Full name*`
  String get register_full_name {
    return Intl.message(
      'Full name*',
      name: 'register_full_name',
      desc: '',
      args: [],
    );
  }

  /// `Your full name`
  String get register_your_full_name {
    return Intl.message(
      'Your full name',
      name: 'register_your_full_name',
      desc: '',
      args: [],
    );
  }

  /// `Phone number`
  String get register_phone_number {
    return Intl.message(
      'Phone number',
      name: 'register_phone_number',
      desc: '',
      args: [],
    );
  }

  /// `Send Verification Code`
  String get register_send_verification {
    return Intl.message(
      'Send Verification Code',
      name: 'register_send_verification',
      desc: '',
      args: [],
    );
  }

  /// `User`
  String get user_role_user {
    return Intl.message(
      'User',
      name: 'user_role_user',
      desc: '',
      args: [],
    );
  }

  /// `Admin`
  String get user_role_admin {
    return Intl.message(
      'Admin',
      name: 'user_role_admin',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<AppL10n> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en', countryCode: 'GB'),
      Locale.fromSubtags(languageCode: 'es', countryCode: 'ES'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<AppL10n> load(Locale locale) => AppL10n.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
