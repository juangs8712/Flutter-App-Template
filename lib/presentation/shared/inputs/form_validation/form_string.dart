
part of '../inputs.dart';

// Define input validation errors
enum FormStringError { empty, length }

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// Extend FormzInput and provide the input type and error type.
class FormString extends BaseFormzInput<String, FormStringError> {
  final int minLength;
  // -----------------------------------------------------
  // Call super.pure to represent an unmodified form input.
  const FormString.pure({ String? value, this.minLength = 1, super.errorTextEmpty }) : super.pure( value: value ?? '');
  // -----------------------------------------------------
  // Call super.dirty to represent a modified form input.
  const FormString.dirty({ String? value, this.minLength = 1, super.errorTextEmpty }) : super.dirty( value: value ?? '');

  // -----------------------------------------------------
  // Make a copyWith method.
  FormString copyWith({ String? value, int ? minLength, String? errorTextEmpty} ){
    if ( isPure && ( value == this.value || value == null ) ) {
      return FormString.pure(
        value          : this.value,
        minLength      : minLength      ?? this.minLength,
        errorTextEmpty : errorTextEmpty ?? this.errorTextEmpty,
      );
    } 
    else {
      return FormString.dirty( 
        value          : value          ?? this.value, 
        minLength      : minLength      ?? this.minLength,
        errorTextEmpty : errorTextEmpty ?? this.errorTextEmpty,
      );
    }
  }
  // -----------------------------------------------------
  FormString copyDirty({ String? value, int ? minLength, String? errorTextEmpty} ){
    return FormString.dirty( 
      value          : value          ?? this.value, 
      minLength      : minLength      ?? this.minLength,
      errorTextEmpty : errorTextEmpty ?? this.errorTextEmpty,
    ); 
  }
  // -----------------------------------------------------
  // Override validator to handle validating a given input value.
  @override
  FormStringError? validator(String value) {
    if ( value.isEmpty || value.trim().isEmpty ) return FormStringError.empty;
    if ( value.length < minLength ) return FormStringError.length;

    return null;
  }
  // -----------------------------------------------------
  /// Whether the [FormzInput] value is valid according to the overridden validator.
  /// 
  /// Returns true if validator returns null for the current [FormzInput] value and isPure == false. Returns false otherwise
  @override
  bool get isValid => !isPure && validator(value) == null;
  // -----------------------------------------------------
  @override
  String? get errorText {
    if ( isValid || isPure ) return null;
    if ( displayError == FormStringError.empty ) return errorTextEmpty ?? 'Este campo es requerido';
    if ( displayError == FormStringError.length ) return 'Mínimo de $minLength caracteres';
    
    return null;
  }
  // -----------------------------------------------------
  @override
  String toString() => value;
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~