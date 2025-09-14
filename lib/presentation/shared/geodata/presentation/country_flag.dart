import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// {@template country_flag}
/// [CountryFlag] Se encarga de cargar la imagen de la bandera
/// correspondiente al [locale] pasado como parámetro.
/// {@endtemplate}
class CountryFlag extends StatelessWidget {
  final Locale locale;
  final double? width;
  final BorderRadiusGeometry? borderRadius;


  /// {@macro country_flag}
  const CountryFlag({
    super.key, 
    required this.locale,
    this.width,
    this.borderRadius,
  });

  
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: _getFlagPath(locale), 
      builder: (context, snapshot) {
        if ( snapshot.hasData && snapshot.data!.isNotEmpty ) {

          return Container(
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(
              borderRadius: borderRadius,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(150),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                )
              ]
            ),
            child: Image.asset(
              snapshot.data!,
              width: width ?? 45,
              fit: BoxFit.fitWidth,
            ),
          );
        }
        return const Icon( Icons.question_mark_rounded );
      },
    );
  }
  // -----------------------------------------------------
  Future<String> _getFlagPath(Locale locale) async{
    try {
      final path = 'assets/flags/${locale.countryCode?.toLowerCase()}.png' ;
      await rootBundle.load( path );
      return path;
    } catch (e) {
      return '';
    }
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
