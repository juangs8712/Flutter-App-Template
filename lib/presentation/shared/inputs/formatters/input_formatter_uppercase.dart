
import 'package:flutter/services.dart' 
    show TextEditingValue, TextInputFormatter, TextSelection;

// ~~~~~~~~~~~show FilteringTextInputFormatter, TextEditingValue, TextInputFormatter, TextSelection, newcase allow to enter only int values in a TextField widget.
/// 
/// Ej:
/// ```
/// TextFormField(
///   inputFormatters: [ InputFormatterUppercase() ],
/// ),
/// ```
class InputFormatterUppercase extends TextInputFormatter {
  
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue, TextEditingValue newValue) {
      if ( newValue.text.isEmpty ) return newValue;
      
      return TextEditingValue(
        text: newValue.text.toUpperCase(),
        selection: TextSelection.collapsed(offset: newValue.text.length),
      );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
