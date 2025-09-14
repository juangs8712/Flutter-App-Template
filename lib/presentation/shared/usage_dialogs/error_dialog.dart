
part of 'usage_dialogs.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
mixin ErrorDialogMixin {
  // -----------------------------------------------------
  Future<void> showErrorDialog({
    required String message,
    bool barrierDismissible = false,
    EdgeInsetsGeometry? contentPadding
  }) {
    final context = AppRouter.context;

    // * titulo del dialogo
    const title = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // titulo del dialogo
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon( Icons.error_outline, color: Colors.red,),
            SizedBox( width: 10,),
            Text( 'Error!' )
          ],
        ),
        Divider()
      ],
    );

    // * Contenido del dialogo
    final content = SizedBox(
      width: 450,
      child: Text( 
        message,
        style: Theme.of(context).textTheme.bodyLarge,
      ) 
    );

    // acciones del dialogo
    final List<Widget> actions = [
      TextButton(
        onPressed: ()=>context.pop(), 
        child: const Padding(
          padding:  EdgeInsets.symmetric( vertical: 5, horizontal: 5 ),
          child: Text('Cerrar'),
        ))
    ];

    return showGeneralDialog<void>(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierLabel: '',
      transitionDuration: const Duration( milliseconds: 250 ),
      pageBuilder: (context, animation, secondaryAnimation) {
        return ScaleTransition(
          scale: animation,
          child: _showCupertinoDialog
            ? CupertinoAlertDialog( 
                title: title,
                content: Padding(
                  padding: contentPadding ?? const EdgeInsets.symmetric(vertical: 10),
                  child: content,
                ),
                actions: actions,
              )
            : AlertDialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)
                ),
                title: title,
                content: content,
                actions: actions,
              )
        );
      },
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~