import 'package:flutter/services.dart' 
    show TextEditingValue, TextInputFormatter, TextSelection;

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class InputFormatterDouble extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue, TextEditingValue newValue) {
      if ( newValue.text.isEmpty || newValue.text == '-' ) {
        return newValue;
      }
      // Check if the value entered is a real number.
      // If it is not, show an error message to the user.
      if ( double.tryParse(newValue.text) == null ) {
        return TextEditingValue(
          text: oldValue.text,
          selection: TextSelection.collapsed(offset: oldValue.text.length),
        );
      }

      // The value is a real number.
      return newValue;
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
