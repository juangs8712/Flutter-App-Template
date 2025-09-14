
part of '../inputs.dart';

// Define input validation errors
enum FormIterableError { empty, length }

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// Extend FormzInput and provide the input type and error type.
class FormIterable<T> extends BaseFormzInput<Iterable<T>, FormIterableError> {
  final int minLength;
  // -----------------------------------------------------
  // Call super.pure to represent an unmodified form input.
  const FormIterable.pure({ Iterable<T>? value, this.minLength = 1, super.errorTextEmpty }) : super.pure( value: value ?? const[]);
  // -----------------------------------------------------
  // Call super.dirty to represent a modified form input.
  const FormIterable.dirty({ Iterable<T>? value, this.minLength = 1, super.errorTextEmpty }) : super.dirty( value: value ?? const[]);

  // -----------------------------------------------------
  // Make a copyWith method.
  FormIterable<T> copyWith({ Iterable<T>? value, int? minLength, String? errorTextEmpty } ){
    if ( isPure && ( value == this.value || value == null ) ) {
      return FormIterable.pure(
        value          : this.value,
        minLength      : minLength      ?? this.minLength,
        errorTextEmpty : errorTextEmpty ?? this.errorTextEmpty,
      );
    }
    else {
      return copyDirty(
        value          : value,
        minLength      : minLength,
        errorTextEmpty : errorTextEmpty,
      );
    }
  }
  // -----------------------------------------------------
  FormIterable<T> copyDirty({ Iterable<T>? value, int ? minLength, String? errorTextEmpty} ){
    return FormIterable.dirty(
      value          : value          ?? this.value,
      minLength      : minLength      ?? this.minLength,
      errorTextEmpty : errorTextEmpty ?? this.errorTextEmpty,
    ); 
  }
  // -----------------------------------------------------
  // Override validator to handle validating a given input value.
  @override
  FormIterableError? validator(Iterable<T> value) {
    if ( value.isEmpty ) return FormIterableError.empty;
    if ( value.length < minLength ) return FormIterableError.length;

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
    if ( displayError == FormIterableError.empty ) return errorTextEmpty ?? 'Este campo es requerido';
    if ( displayError == FormIterableError.length ) return 'Mínimo de $minLength elementos';
    
    return null;
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~