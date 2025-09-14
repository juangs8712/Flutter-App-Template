
part of '../inputs.dart';

// Define input validation errors
enum FormEmailError { empty, format }

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// Extend FormzInput and provide the input type and error type.
class FormEmail extends FormzInput<String, FormEmailError> {
  static final RegExp emailRegExp = RegExp(
    // r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+"
    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9-]+(?:\.[a-zA-Z0-9-]+)*\.[a-zA-Z]{2,}$"
  );

  // -----------------------------------------------------
  // Call super.pure to represent an unmodified form input.
  const FormEmail.pure({String? value,}) : super.pure( value ?? '');

  // -----------------------------------------------------
  // Call super.dirty to represent a modified form input.
  const FormEmail.dirty({ String? value }) : super.dirty( value ?? '' );

  // -----------------------------------------------------
  // Override validator to handle validating a given input value.
  @override
  FormEmailError? validator(String value) {
    if ( value.isEmpty || value.trim().isEmpty ) return FormEmailError.empty;
    if ( ! emailRegExp.hasMatch( value ) ) return FormEmailError.format;

    return null;
  }
  
  // -----------------------------------------------------
  /// Whether the [FormzInput] value is valid according to the overridden validator.
  /// 
  /// Returns true if validator returns null for the current [FormzInput] value and isPure == false. Returns false otherwise
  @override
  bool get isValid => !isPure && validator(value) == null;
  // -----------------------------------------------------
  // Make a copyWith method.
  FormEmail copyWith({ String? value, } ){
    if ( isPure && ( value == this.value || value == null ) ) {
      return FormEmail.pure( value: this.value );
    } 
    else {
      return copyDirty( value: value ?? this.value );
    }
  }
  // -----------------------------------------------------
  FormEmail copyDirty({ String? value, } ){
    return FormEmail.dirty( 
      value: value ?? this.value, 
    ); 
  }
  // -----------------------------------------------------

  String? get errorText{

    if ( isValid || isPure ) return null;
    
    return displayError?.errorText;
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
extension on FormEmailError{
  String get errorText {
    switch (this) {
      case FormEmailError.empty:
        return 'El correo electrónico es requerido';
      case FormEmailError.format:
        return 'El correo no es válido';
    }
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~