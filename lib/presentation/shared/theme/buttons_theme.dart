part of 'app_theme.dart';

// -----------------------------------------------------
ButtonThemeData buttonThemeData(ColorPalette colorPalette) {
  return const ButtonThemeData().copyWith(
    buttonColor: colorPalette.primaryColorLight,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular( 5 )
    )
  );
}
// -----------------------------------------------------
ElevatedButtonThemeData elevatedButtonThemeData(ColorPalette colorPalette) {
  return ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: colorPalette.primaryColor,
      disabledBackgroundColor: colorPalette.neutral.withValues( alpha: 0.3),
      disabledForegroundColor: colorPalette.neutral,
      foregroundColor: colorPalette.textDark, // Esto define el color del texto por defecto
      padding: const EdgeInsets.symmetric( horizontal: 30, vertical: 0),
      textStyle: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        fontFamily: 'NunitoSans'
      ),
      minimumSize: const Size(48, 48),
      shape: RoundedRectangleBorder( borderRadius: BorderRadius.circular( 10 ) ),
      // shadowColor: colorPalette.neutral,
      // maximumSize: const Size(1000, 48),
      // side: BorderSide( color: colorPalette.neutral ),
    )
  );
}
// -----------------------------------------------------
FilledButtonThemeData filledButtonThemeData( ColorPalette colorPalette) {
  return FilledButtonThemeData(
    style: FilledButton.styleFrom(
      backgroundColor: colorPalette.primaryColorLight,
      foregroundColor: colorPalette.primaryColorDark,
      minimumSize: const Size(48, 32),
      shape: RoundedRectangleBorder( borderRadius: BorderRadius.circular( 8 ) ),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      textStyle: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w500
      ),
    ),
  );
} 
// -----------------------------------------------------
FloatingActionButtonThemeData floatingActionButtonThemeData(ColorPalette colorPalette) {
  return FloatingActionButtonThemeData(
    backgroundColor: colorPalette.primaryColor,
    foregroundColor: colorPalette.primaryColorLight,
    splashColor: colorPalette.primaryColorDark,
    hoverColor: colorPalette.primaryColorLight,
    focusColor: colorPalette.primaryColorDark,
    hoverElevation: 10,
    focusElevation: 10,
    elevation: 10,
    disabledElevation: 0,
    highlightElevation: 10,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular( 5 )
    )
  );
}
// -----------------------------------------------------
IconButtonThemeData iconButtonThemeData( ColorPalette colorPalette ){
  return IconButtonThemeData(
    style: IconButton.styleFrom(
      padding: const EdgeInsets.all(10),
      highlightColor: colorPalette.primaryColorLight,
      hoverColor: colorPalette.primaryColorLight,
      focusColor: colorPalette.primaryColorDark,
      minimumSize: const Size(40, 40),
    )
  );
}
// -----------------------------------------------------
OutlinedButtonThemeData outlinedButtonThemeData(ColorPalette colorPalette){
  return OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      // backgroundColor: colorPalette.primaryColorLight.withValues( alpha: 0.5),
      foregroundColor: colorPalette.primaryColorDark,
      disabledBackgroundColor: colorPalette.primaryColorLight.withValues( alpha: 0.2),
      disabledForegroundColor: colorPalette.primaryColorDark.withValues( alpha: 0.5),
      minimumSize: const Size(48, 28),

      surfaceTintColor: Colors.yellow,
      shape: RoundedRectangleBorder( borderRadius: BorderRadius.circular( 7 ) ),
      // side: BorderSide(
      //   color: colorPalette.primaryColor,
      //   width: 1
      // ),
      textStyle: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        fontFamily: 'NunitoSans',
      ),
    )
  );
}
// -----------------------------------------------------
TextButtonThemeData textButtonThemeData(ColorPalette colorPalette) {
  return TextButtonThemeData(style: TextButton.styleFrom(
    // foregroundColor define el color del texto
    foregroundColor: colorPalette.primaryColor,
    minimumSize: const Size(48, 20),
    textStyle: const TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w600
    )
  ),
);
}
// -----------------------------------------------------