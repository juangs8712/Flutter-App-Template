part of 'usage_dialogs.dart';

mixin SimpleDialogMixin {
  // -----------------------------------------------------
  Future<T?> showSimpleDialog<T>({
    required Widget content,
    Widget? title,
    String? titleText,
    List<Widget>? actions,
    bool barrierDismissible = true,
    EdgeInsetsGeometry? contentPadding,
  }) async {
    final context = AppRouter.context;
    final titleStyle = Theme.of(context).textTheme.titleLarge;
    
    final dialogTitle = titleText != null
              ? Align(child: Text( titleText, style: titleStyle, ))
              : title;
    return await showGeneralDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierLabel: '',
      transitionDuration: const Duration( milliseconds: 250 ),
      pageBuilder: (context, animation, secondaryAnimation) {

        return ScaleTransition(
          scale: animation,
          child: _showCupertinoDialog 
          ? CupertinoAlertDialog( 
              title: dialogTitle,
              content: Padding(
                padding: contentPadding ?? EdgeInsets.zero,
                child: Material(
                  color: Colors.transparent,
                  child: content,
                ),
              ),
              actions: actions ?? [],
            ) 
          : AlertDialog(
              title: dialogTitle,
              content: content,
              actions: actions,
              contentPadding: contentPadding,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular( 7 ),
              ),
            )
        );
      },
    );
  }
  // -----------------------------------------------------
}