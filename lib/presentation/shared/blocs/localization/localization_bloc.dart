import 'dart:ui';

import 'package:bloc/bloc.dart';

import '../../../../domain/repositories/settings_repository.dart';
import '../../../i18n/generated/l10n.dart';



part 'localization_event.dart';
part 'localization_state.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class LocalizationBloc extends Bloc<LocalizationEvent, LocalizationState> {
  final SettingsRepository _settingsRepository;
  // -----------------------------------------------------
  LocalizationBloc(this._settingsRepository) : super( const LocalizationState()) {
    on<OnChangeLocale>( _onOnChangeLanguege );

    _init();
  }  
  // -----------------------------------------------------
  void _onOnChangeLanguege( OnChangeLocale event, Emitter<LocalizationState> emit) async {
    await _settingsRepository.save( _localeLanguageCodeKey, event.locale.languageCode );
    await _settingsRepository.save( _localeScriptCodeKey,   event.locale.scriptCode   ?? '' );
    await _settingsRepository.save( _localeCountryCodeKey,  event.locale.countryCode  ?? '' );

    emit(state.copyWith(
      locale: event.locale
    ));
  }
  // -----------------------------------------------------
  void _init(){
    final get = _settingsRepository.get<String>;

    final languageCode  = get( _localeLanguageCodeKey );
    String? scriptCode  = get( _localeScriptCodeKey )  ?? '';
    String? countryCode = get( _localeCountryCodeKey ) ?? '';

    if ( scriptCode.isEmpty )  scriptCode = null;
    if ( countryCode.isEmpty ) countryCode = null;

    Locale locale;
    if ( languageCode == null || languageCode.isEmpty ) {
      locale = AppL10n.delegate.supportedLocales.first;
    }else{
      locale = Locale.fromSubtags(
        languageCode: languageCode,
        scriptCode:   scriptCode,
        countryCode:  countryCode
      );
    }

    add(OnChangeLocale(locale));
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~