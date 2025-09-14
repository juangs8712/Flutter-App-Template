
part of 'usage_dialogs.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
mixin InputDialogMixin {
  // -----------------------------------------------------
  /// Muestra un diálogo con un TexTFormField para la entrada de texto.
  /// El TextForlField tiene validación para cadenas vacias y de forma 
  /// opcional el mínimo de caracteres requeridos.
  Future<String?> showInputDialog({
    required String title,
    required String labelText,
    String? hintText,
    String? initialValue,
    int minLength = 1,
    List<TextInputFormatter>? inputFormatters
  }) async {
    // showMenu(context: context, position: position, items: items)
    FormString inputValue = initialValue != null
      ? FormString.dirty( value: initialValue, minLength: minLength )
      : FormString.pure( minLength: minLength );
    
    void Function()? onPressed;

    return await showGeneralDialog<String>(
      context: AppRouter.context,
      pageBuilder: (context, animation, secondaryAnimation){

        return ScaleTransition(
          scale: animation,
          child: AlertDialog(
            title: Text( title, style: Theme.of(context).textTheme.titleLarge),
            shape: RoundedRectangleBorder( borderRadius: BorderRadius.circular( 10 ) ),
            content: Material(
              color: Colors.transparent,
              child: StatefulBuilder(
                builder: (context, setState) {
                  final screenWidth = MediaQuery.of(context).size.width;
                  final double width = min(400, screenWidth - 100);
          
                  return SizedBox(
                    width: width,
                    child: Form(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // TextField para la entrada de texto
                          TextFormField(
                            autofocus: true,
                            initialValue: initialValue,
                            inputFormatters: inputFormatters,
                            decoration: InputDecoration(
                              hintText: hintText,
                              labelText: labelText,
                              errorText: inputValue.errorText
                            ),
                            onChanged: (value) => setState((){
                              inputValue = inputValue.copyWith(value: value);
                              onPressed = Formz.validate([inputValue,])
                                ? () => context.pop( inputValue.value.trim() )
                                : null;
                            }),
                          ),
                          const SizedBox( height: 30 ),
          
                          Wrap(
                            alignment: WrapAlignment.end,
                            spacing: 10,
                            runSpacing: 10,
                            children: [
                              FilledButton.icon(
                                onPressed: ()=> AppRouter.context.pop(),
                                icon: Icon( Icons.cancel_outlined, color: Colors.red[300], ),
                                label: const Text( 'Cancelar' ),
                              ),
          
                              // boton de aceptar
                              FilledButton.icon(
                                icon: const Icon( Icons.save_alt_sharp ),
                                label: const Text( 'Aceptar' ),
                                onPressed: onPressed,
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~