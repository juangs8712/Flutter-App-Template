part of 'localization_bloc.dart';

const String _localeLanguageCodeKey = 'localeLanguageCode';
const String _localeScriptCodeKey   = 'localeScriptCode';
const String _localeCountryCodeKey  = 'localeCountryCode';
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
final
class LocalizationState {
  final Locale? locale;

  const LocalizationState({this.locale});

  // -----------------------------------------------------
  LocalizationState copyWith({
    Locale? locale,
  }) {
    return LocalizationState(
      locale: locale ?? this.locale,
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~