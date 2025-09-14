part of 'app_theme.dart';

// -----------------------------------------------------
InputDecorationTheme inputDecorationTheme(ColorPalette colorPalette){
  return const InputDecorationTheme().copyWith(
    contentPadding: const EdgeInsets.symmetric( horizontal: 10, vertical: 8 ),
    // border: const OutlineInputBorder( borderSide: BorderSide(color: Colors.grey)),
    // enabledBorder: UnderlineInputBorder( borderSide: BorderSide(color: Colors.black.withValues( alpha: 0.2)) ),
    // focusedBorder: UnderlineInputBorder( borderSide: BorderSide(color: colorPalette.primaryColor) ),
    // focusedErrorBorder: const UnderlineInputBorder( borderSide: BorderSide(color: Colors.red) ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: colorPalette.colorScheme!.secondaryContainer.withAlpha(70)),
      borderRadius: BorderRadius.circular(7)
    ),
    disabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: colorPalette.colorScheme!.secondaryContainer.withAlpha(30)),
      borderRadius: BorderRadius.circular(7)
    ),
    focusedBorder: OutlineInputBorder( 
      borderSide: BorderSide(color: colorPalette.primaryColorDark.withAlpha(100)),
      borderRadius: BorderRadius.circular(7)
    ),
    fillColor: const Color(0xFFFDFDFD),
    filled: true,
    border: UnderlineInputBorder( 
      borderSide: BorderSide(color: Colors.black.withValues( alpha: 0.2)),
      borderRadius: BorderRadius.circular(7),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: colorPalette.colorScheme!.error ),
      borderRadius: BorderRadius.circular(7)
    ),
    errorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: colorPalette.colorScheme!.error.withAlpha(130) ),
      borderRadius: BorderRadius.circular(7)
    ),
    labelStyle:  TextStyle( color: colorPalette.neutral, fontSize: 16, fontWeight: FontWeight.w400, fontFamily: 'PlusJakartaSans' ),
    hintStyle:   TextStyle( color: colorPalette.neutral, fontSize: 14, fontWeight: FontWeight.w400, fontFamily: 'PlusJakartaSans'  ),
    helperStyle: TextStyle( color: colorPalette.primaryColorDark, fontSize: 11 ),
    prefixStyle: TextStyle( color: colorPalette.primaryColorDark, fontSize: 16 )
  );
}
// -----------------------------------------------------
TextTheme textTheme( ColorPalette colorPalette ) {
  return const TextTheme().copyWith(
    // EL bodyLarge define el tamaño del texto de los TextField y TextFormField
    // body
    bodyLarge: TextStyle(
      fontSize: 16,
      fontFamily: 'PlusJakartaSans',
      fontWeight: FontWeight.w400,
      color: colorPalette.textDark
    ),

    bodyMedium: TextStyle(
      fontSize: 14,
      fontFamily: 'PlusJakartaSans',
      fontWeight: FontWeight.w400,
      color: colorPalette.textDark
    ),

    bodySmall: TextStyle(
      fontSize: 12,
      fontFamily: 'PlusJakartaSans',
      fontWeight: FontWeight.w400,
      color: colorPalette.textDark
    ),

    // display
    displayLarge: TextStyle(
      fontWeight: FontWeight.w700,
      fontSize: 26,
      fontFamily: 'PlusJakartaSans',
      color: colorPalette.textDark
    ),

    displayMedium: TextStyle(
      fontWeight: FontWeight.w700,
      fontSize: 24,
      fontFamily: 'PlusJakartaSans',
      color: colorPalette.textDark
    ),

    displaySmall: TextStyle(
      fontWeight: FontWeight.w700,
      fontSize: 22,
      fontFamily: 'PlusJakartaSans',
      color: colorPalette.textDark
    ),

    // headLine
    headlineLarge: TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 20,
      fontFamily: 'PlusJakartaSans',
      color: colorPalette.textDark
    ),

    headlineMedium: TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 18,
      fontFamily: 'PlusJakartaSans',
      color: colorPalette.textDark
    ),

    headlineSmall: TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 16,
      fontFamily: 'PlusJakartaSans',
      color: colorPalette.textDark
    ),
    
    // El labelLarge define el tamaño del texto de widgets como el ElevatedButton y los Chip
    // label
    labelLarge: TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 14,
      fontFamily: 'PlusJakartaSans',
      color: colorPalette.textDark
    ),

    labelMedium: TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 12,
      fontFamily: 'PlusJakartaSans',
      color: colorPalette.textDark
    ),

    labelSmall: TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 10,
      fontFamily: 'PlusJakartaSans',
      color: colorPalette.textDark
    ),

    // Title
    titleLarge: TextStyle(
      fontWeight: FontWeight.w700,
      fontSize: 20,
      fontFamily: 'PlusJakartaSans',
      color: colorPalette.textDark
    ),

    titleMedium: TextStyle(
      fontWeight: FontWeight.w700,
      fontSize: 18,
      fontFamily: 'PlusJakartaSans',
      color: colorPalette.textDark
    ),

    titleSmall: TextStyle(
      fontWeight: FontWeight.w700,
      fontSize: 16,
      fontFamily: 'PlusJakartaSans',
      color: colorPalette.textDark
    ),        
  );
}
// -----------------------------------------------------