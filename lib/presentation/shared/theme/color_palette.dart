part of 'app_theme.dart';
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
@immutable
class ColorPalette {
  final Color primaryColor;
  final Color primaryColorLight;
  final Color primaryColorDark;
  final Color scaffoldBackgroundColor;
  final Color textLight;
  final Color textDark;
  final Color neutral;
  final ColorScheme? colorScheme;
  // -----------------------------------------------------
  const ColorPalette({
    required this.primaryColor,
    required this.primaryColorLight,
    required this.primaryColorDark,
    required this.scaffoldBackgroundColor,
    required this.textLight,
    required this.textDark,
    required this.neutral,
    this.colorScheme,
  });
  // -----------------------------------------------------
  ColorPalette copyWith({
    Color? primaryColor,
    Color? primaryColorLight,
    Color? primaryColorDark,
    Color? scaffoldBackgroundColor,
    Color? textLight,
    Color? textDark,
    Color? neutral,
    ColorScheme? colorScheme,
  }) => ColorPalette(
        primaryColor            : primaryColor            ?? this.primaryColor,
        primaryColorLight       : primaryColorLight       ?? this.primaryColorLight,
        primaryColorDark        : primaryColorDark        ?? this.primaryColorDark,
        scaffoldBackgroundColor : scaffoldBackgroundColor ?? this.scaffoldBackgroundColor,
        textLight               : textLight               ?? this.textLight,
        textDark                : textDark                ?? this.textDark,
        neutral                 : neutral                 ?? this.neutral,
        colorScheme             : colorScheme             ?? this.colorScheme,
      );
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
