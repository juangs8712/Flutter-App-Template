import 'package:flutter/material.dart';

part 'color_palette.dart';
part 'text_input_theme.dart';
part 'buttons_theme.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// const _customColor = Color( 0xFFEB506B );
// -----------------------------------------------------
const colorPaletteLight = ColorPalette(
  primaryColor            : Color(0xFFEC8664),
  primaryColorLight       : Color( 0xFFF5F0F0 ),
  primaryColorDark        : Color( 0xFF0C2107 ),
  scaffoldBackgroundColor : Color( 0xFFFFFFFF ),
  neutral                 : Color( 0xFF696969 ),
  textLight               : Color( 0xFFF5F0F0 ),
  textDark                : Color( 0xFF0C2107 ),

  colorScheme             : ColorScheme.light(
    primary               : Color( 0xFFE65B2E ),
    secondary             : Color( 0xFF3D1447 ),
    tertiary              : Color( 0xFF0B9F2B ), 
    surface               : Color( 0xFFFFFFFF ),
    error                 : Color( 0xFFFD293D ),
    onPrimary             : Color( 0xFFFFFFFF ),
    onSecondary           : Color( 0xFFFFFFFF ),
    onSurface             : Color( 0xFF000000 ),
    onError               : Color( 0xFFFFFFFF ),
    brightness            : Brightness.light,
    primaryContainer      : Color( 0xFFF8F9FE ),
    primaryFixed          : Color( 0xFF696969 ),
    onPrimaryContainer    : Color( 0xFF1B85F3 ),
    secondaryContainer    : Color( 0xFFA4A4A4 ),
    secondaryFixed        : Color( 0xFF959595 ),
    onSecondaryContainer  : Color( 0xFFD1E6FF ),
    tertiaryContainer     : Color( 0xFF8DDDFF ),
  ), 
);

final colorPaletteDark = ColorPalette(
  primaryColor            :const Color(0xFF00A2A9),
  primaryColorLight       :const Color(0xFF303236),
  primaryColorDark        :const Color(0xFFFFFFFF),
  scaffoldBackgroundColor :const Color(0xFF17191C),
  textLight               :colorPaletteLight.textDark,
  textDark                :colorPaletteLight.textLight,
  neutral                 :const Color( 0xFF928E8D ),
  colorScheme             : const ColorScheme.dark(), 
);
// -----------------------------------------------------

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class AppTheme{

  // -----------------------------------------------------
  const AppTheme();
  // -----------------------------------------------------
  ThemeData getTheme({ bool brightness = true }){
    final colorPalette = brightness ? colorPaletteLight : colorPaletteDark;

    return ThemeData().copyWith(
      // colorSchemeSeed: colorPalette.primaryColor,
      brightness              : brightness ?  Brightness.light : Brightness.dark,
      primaryColor            : colorPalette.primaryColor,
      primaryColorLight       : colorPalette.primaryColorLight,
      primaryColorDark        : colorPalette.primaryColorDark,
      secondaryHeaderColor    : colorPaletteLight.primaryColorDark,
      scaffoldBackgroundColor : colorPalette.scaffoldBackgroundColor,
      colorScheme             : colorPalette.colorScheme,

      
      // ..................................................
      // Text and input themes
      textTheme: textTheme(colorPalette),
      inputDecorationTheme: inputDecorationTheme(colorPalette),

      // Buttons Styles
      buttonTheme               : buttonThemeData(colorPalette),
      outlinedButtonTheme       : outlinedButtonThemeData(colorPalette),
      elevatedButtonTheme       : elevatedButtonThemeData(colorPalette),
      floatingActionButtonTheme : floatingActionButtonThemeData(colorPalette),
      filledButtonTheme         : filledButtonThemeData(colorPalette),
      iconButtonTheme           : iconButtonThemeData(colorPalette),
      textButtonTheme           : textButtonThemeData(colorPalette),

      // ..................................................
      appBarTheme: const AppBarTheme().copyWith(
        backgroundColor: colorPalette.scaffoldBackgroundColor,
        centerTitle: true,
        titleTextStyle: TextStyle( 
          color: colorPalette.primaryColorDark,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          fontFamily: 'NunitoSans'
        ),
        iconTheme: const IconThemeData().copyWith(
          color: colorPalette.primaryColorDark.withValues( alpha: 0.8)
        )
      ),
      // ..................................................
      bottomNavigationBarTheme: const BottomNavigationBarThemeData().copyWith(
        backgroundColor: colorPalette.scaffoldBackgroundColor,
        selectedItemColor: colorPalette.primaryColor,
        unselectedItemColor: colorPalette.primaryColorDark.withValues( alpha: 0.4),
        
      ),
      // ..................................................
      cardTheme: const CardThemeData().copyWith(
        color: colorPalette.scaffoldBackgroundColor,
        elevation: 5,
        shadowColor: colorPalette.primaryColorDark.withValues( alpha: 0.2),
        margin: const EdgeInsets.all(5),
        
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide( 
            color: colorPalette.primaryColorLight.withValues( alpha: 0.2),
            width: 1,
            strokeAlign: BorderSide.strokeAlignOutside
          )
        )
      ),
      // ..................................................
      chipTheme: const ChipThemeData().copyWith(
        backgroundColor: colorPalette.primaryColorLight,
        disabledColor: colorPalette.primaryColorDark.withValues( alpha: 0.5),
        selectedColor: colorPalette.primaryColorDark,
        secondarySelectedColor: colorPalette.primaryColorDark,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0), 
        labelPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
          side: const BorderSide( color: Colors.transparent, )
        ),
        labelStyle: TextStyle(
          color: colorPalette.primaryColorDark,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          fontFamily: 'NunitoSans'
        ),
        secondaryLabelStyle: TextStyle(
          color: colorPalette.primaryColorLight,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          fontFamily: 'NunitoSans'
        ),
        brightness: brightness ? Brightness.light : Brightness.dark
      ),
      // ..................................................
      dialogTheme: const DialogThemeData().copyWith(
        backgroundColor: colorPalette.scaffoldBackgroundColor,
        titleTextStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 20,
          color: colorPalette.primaryColorDark
        ),
        contentTextStyle: TextStyle(
          fontSize: 15,
          color: colorPalette.primaryColorDark
        ),
      ),
      // ..................................................
      dividerTheme: const DividerThemeData().copyWith(
        color: colorPalette.neutral.withValues( alpha: 0.5)
      ),
      // .............................................
      iconTheme: const IconThemeData().copyWith(
        color: colorPalette.primaryColorDark
      ),
      // ..................................................
      // ListTile
      listTileTheme : const ListTileThemeData().copyWith( 
        iconColor: colorPalette.primaryColorDark,
        titleTextStyle: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 16,
          color: colorPalette.primaryColorDark
        ),
        subtitleTextStyle: TextStyle(
          fontSize: 14,
          color: colorPalette.primaryColorDark
        ),
        leadingAndTrailingTextStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 18,
          color: colorPalette.primaryColorDark
        ),
      ),
      // ..................................................
      progressIndicatorTheme: const ProgressIndicatorThemeData().copyWith(
        color: colorPalette.primaryColorDark,
        linearTrackColor: colorPalette.primaryColorLight,
        circularTrackColor: colorPalette.primaryColorLight,
        refreshBackgroundColor: colorPalette.primaryColorDark,
      ),
      // ..................................................
      popupMenuTheme: PopupMenuThemeData(
        color: colorPalette.primaryColorLight
      ),
      // .............................................
      tabBarTheme: const TabBarThemeData().copyWith(
        // labelColor: colorPalette.primaryColorDark,
        // unselectedLabelColor: colorPalette.primaryColorDark.withValues( alpha: 0.5),
        dividerColor: Colors.transparent,
        labelPadding: EdgeInsets.zero,
        tabAlignment: TabAlignment.fill,
        indicatorSize: TabBarIndicatorSize.tab,
        splashBorderRadius: BorderRadius.circular( 15 ),
        indicator: BoxDecoration(
          color: colorPalette.primaryColor,
          borderRadius: BorderRadius.circular(15),
        ),
        labelStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          fontFamily: 'NunitoSans',
          color: colorPalette.scaffoldBackgroundColor
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          fontFamily: 'NunitoSans',
          color: colorPalette.primaryColorDark
        )
      ),
      // .............................................
    );

  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~