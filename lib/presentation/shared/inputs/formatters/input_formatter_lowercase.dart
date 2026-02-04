
import 'package:flutter/services.dart' 
    show TextEditingValue, TextInputFormatter, TextSelection;

// ~~~~~~~~~~~show FilteringTextInputFormatter, TextEditingValue, TextInputFormatter, TextSelection, newcase allow to enter only int values in a TextField widget.
/// 
/// Ej:
/// ```
/// TextFormField(
///   inputFormatters: [ InputFormatterLowercase() ],
/// ),
/// ```
class InputFormatterLowercase extends TextInputFormatter {
  
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue, TextEditingValue newValue) {
      if ( newValue.text.isEmpty ) return newValue;

      return TextEditingValue(
        text: newValue.text.toLowerCase(),
        selection: TextSelection.collapsed(offset: newValue.text.length),
      );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
