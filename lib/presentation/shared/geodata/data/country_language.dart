
import 'package:equatable/equatable.dart';

part 'country_language_data.dart';
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class CountryLanguages {
  final List<String> languageFamilies;
  final List<Language> languages;
  final List<Country> countries;
  final List<List<String>> locales;
  final List<DialCode> dialCodes;

  const CountryLanguages({
    required this.languageFamilies,
    required this.languages,
    required this.countries,
    required this.locales,
    required this.dialCodes,
  });
  // -----------------------------------------------------
  factory CountryLanguages.fromMap(Map<String, dynamic> map) {
    return CountryLanguages(
      languageFamilies: List<String>.from(map['languageFamilies']),
      languages: List<Language>.from(map['languages']?.map((x) => Language.fromMap(x))),
      countries: List<Country>.from(map['countries']?.map((x) => Country.fromMap(x))),
      locales: List<List<String>>.from(map['locales']?.map((x) => List<String>.from(x))),
      dialCodes: List<DialCode>.from(map['dialCodes']?.map((x) => DialCode.fromMap(x)))
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class Country {
  final String code2;
  final String code3;
  final String numCode;
  final String name;
  final List<String>? languages;
  final List<LangCultureM>? langCultureMs;
  // -----------------------------------------------------
  const Country({
    required this.code2,
    required this.code3,
    required this.numCode,
    required this.name,
    this.languages,
    this.langCultureMs,
  });
  // -----------------------------------------------------
  factory Country.fromMap(Map<String, dynamic> map) {
    return Country(
      code2: map['code_2'] ?? '',
      code3: map['code_3'] ?? '',
      numCode: map['numCode'] ?? '',
      name: map['name'] ?? '',
      languages: List<String>.from(map['languages'] ?? []),
      langCultureMs: map['langCultureMs'] != null ? List<LangCultureM>.from(map['langCultureMs']?.map((x) => LangCultureM.fromMap(x))) : null,
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class LangCultureM {
  final String langCultureName;
  final String displayName;
  final String cultureCode;
  // -----------------------------------------------------
  const LangCultureM({
    required this.langCultureName,
    required this.displayName,
    required this.cultureCode,
  });
  // -----------------------------------------------------
  factory LangCultureM.fromMap(Map<String, dynamic> map) {
    return LangCultureM(
      langCultureName: map['langCultureName'] ?? '',
      displayName: map['displayName'] ?? '',
      cultureCode: map['cultureCode'] ?? '',
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class Language {
  final String iso6391;
  final String iso6392;
  final String iso6392En;
  final String iso6393;
  final List<String> name;
  final List<String> nativeName;
  final Direction direction;
  final String family;
  final List<String>? countries;
  final List<LangCultureM>? langCultureMs;
  // -----------------------------------------------------
  const Language({
    required this.iso6391,
    required this.iso6392,
    required this.iso6392En,
    required this.iso6393,
    required this.name,
    required this.nativeName,
    required this.direction,
    required this.family,
    this.countries,
    this.langCultureMs,
  });
  // -----------------------------------------------------
  factory Language.fromMap(Map<String, dynamic> map) {
    return Language(
      iso6391: map['iso639_1'] ?? '',
      iso6392: map['iso639_2'] ?? '',
      iso6392En: map['iso639_2En'] ?? '',
      iso6393: map['iso639_3'] ?? '',
      name: List<String>.from(map['name']),
      nativeName: List<String>.from(map['nativeName']),
      direction: DirectionExtension.fromMap(map['direction']),
      family: map['family'] ?? '',
      countries: List<String>.from(map['countries'] ?? []),
      langCultureMs: map['langCultureMs'] != null ? List<LangCultureM>.from(map['langCultureMs']?.map((x) => LangCultureM.fromMap(x))) : null,
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class DialCode extends Equatable{
  final String name;
  final String code;
  final String dialCode;
  // -----------------------------------------------------
  const DialCode({
    required this.name,
    required this.code,
    required this.dialCode,
  });
  // -----------------------------------------------------
  factory DialCode.fromMap(Map<String, dynamic> map) {
    return DialCode(
      name: map['name'] ?? '',
      code: map['code'] ?? '',
      dialCode: map['dialCode'] ?? '',
    );
  }
  // -----------------------------------------------------
  factory DialCode.fromDialCode(String dialCode) {
    final dialCodeList = countryLanguageData['dialCodes'] as List<Map<String, String>>;
    final dialCodeMap = dialCodeList.firstWhere(
      (element) => element['dialCode'] == dialCode,
      orElse: () => {'name': '', 'code': '', 'dialCode': ''},
    );
    return DialCode.fromMap(dialCodeMap);
  }
  // -----------------------------------------------------
  @override
  List<Object?> get props => [ name, code, dialCode ];
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
enum Direction {
  ltr,
  rtl
}
extension DirectionExtension on Direction{
  static Direction fromMap( String? direction ){
    if ( direction?.toLowerCase() == 'ltr') {
      return Direction.ltr;
    } else {
      return Direction.rtl;
    }
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
