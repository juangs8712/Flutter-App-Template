
import 'package:flutter/services.dart' 
    show TextEditingValue, TextInputFormatter, TextSelection;
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// InputFormatterInt allow to enter only int values in a TextField widget.
/// 
/// Ej:
/// ```
/// TextFormField(
///   inputFormatters: [ InputFormatterInt() ],
/// ),
/// ```
class InputFormatterInt extends TextInputFormatter {
  
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue, TextEditingValue newValue) {
      if ( newValue.text.isEmpty || newValue.text == '-' ) {
        return newValue;
      }
      // Check if the value entered is a int number.
      // If it is not, show an error message to the user.
      if ( int.tryParse(newValue.text) == null ) {
        return TextEditingValue(
          text: oldValue.text,
          selection: TextSelection.collapsed(offset: oldValue.text.length),
        );
      }

      // The value is a int number.
      return newValue;
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
