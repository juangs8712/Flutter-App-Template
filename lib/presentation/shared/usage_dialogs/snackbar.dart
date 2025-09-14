part of 'usage_dialogs.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
mixin SnackbarMixin {
  // -----------------------------------------------------
  /// Muestra un Snackbar en la parte inferior de la pantalla con información para el usuario.
  Future<void> showSnackbar( {
    Widget? content,
    String? text,
    SnackBarAction? action,
    Color? backgroundColor,
    Color? textColor,
  } ) async{
    final context = AppRouter.context;
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: content ?? Text( 
          text ?? '',
          style: textTheme.bodyLarge?.copyWith(color: textColor ?? theme.colorScheme.onTertiary),
        ),
        duration: const Duration(milliseconds: 4000 ),
        action: action,
        backgroundColor: backgroundColor,
      ),
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~