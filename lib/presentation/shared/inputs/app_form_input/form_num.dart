import 'package:equatable/equatable.dart';

import 'app_form_input.dart';

// Define input validation errors
enum FormNumError { empty, invalid, minValue, maxValue, }

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// Extend FormzInput and provide the input type and error type.
class FormNum<T extends num> extends AppFormInput<String, FormNumError> with EquatableMixin {
  final T? minValue;
  final T? maxValue;
  final String? minErrorText;
  final String? maxErrorText;

  // -----------------------------------------------------
  // Call super.pure to represent an unmodified form input.
  const FormNum.pure({
    this.minValue,
    this.maxValue,
    this.minErrorText,
    this.maxErrorText,
    super.value = '',
    super.errorTextEmpty,
    super.isOptional,
  }) : super.pure();

  // -----------------------------------------------------
  // Call super.dirty to represent a modified form input.
  const FormNum.dirty({
    this.minValue,
    this.maxValue,
    this.minErrorText,
    this.maxErrorText,
    super.value = '',
    super.errorTextEmpty,
    super.isOptional,
  }) : super.dirty();

  // -----------------------------------------------------
  /// Creates a copy of [FormNum].
  @override
  FormNum<T> copyWith({
    T ? minValue,
    T ? maxValue,
    String? minErrorText,
    String? maxErrorText,
    String? value,
    String? errorTextEmpty,
    bool? isOptional
  } ){

    if ( isPure && ( value == this.value || value == null ) ) {
      return FormNum.pure(
        minValue       : minValue       ?? this.minValue,
        maxValue       : maxValue       ?? this.maxValue,
        minErrorText   : minErrorText   ?? this.minErrorText,
        maxErrorText   : maxErrorText   ?? this.maxErrorText,
        value          : value          ?? this.value,
        errorTextEmpty : errorTextEmpty ?? this.errorTextEmpty,
        isOptional     : isOptional     ?? this.isOptional, 
      );
    } 
    else {
      return FormNum.dirty( 
        minValue       : minValue       ?? this.minValue,
        maxValue       : maxValue       ?? this.maxValue,
        minErrorText   : minErrorText   ?? this.minErrorText,
        maxErrorText   : maxErrorText   ?? this.maxErrorText,
        value          : value          ?? this.value, 
        errorTextEmpty : errorTextEmpty ?? this.errorTextEmpty,
        isOptional     : isOptional     ?? this.isOptional, 
      );
    }
  }
  // -----------------------------------------------------
  /// Creates a copy of [FormNum] in a dirty state.
  @override
  FormNum<T> copyDirty({ 
    T ? minValue,
    T ? maxValue,
    String? minErrorText,
    String? maxErrorText,
    String? value,
    String? errorTextEmpty,
    bool? isOptional
  } ){
    return FormNum.dirty( 
      value          : value          ?? this.value, 
      minValue       : minValue       ?? this.minValue,
      maxValue       : maxValue       ?? this.maxValue,
      minErrorText   : minErrorText   ?? this.minErrorText,
      maxErrorText   : maxErrorText   ?? this.maxErrorText,
      errorTextEmpty : errorTextEmpty ?? this.errorTextEmpty,
      isOptional     : isOptional     ?? this.isOptional, 
    ); 
  }
  // -----------------------------------------------------
  T? tryParse(){

    if ( T == int ) {
      return int.tryParse( value ) as T?;
    } else if ( T == double ) {
      return double.tryParse( value ) as T?;
    } else {
      return null;
    }
  }
  // -----------------------------------------------------
  T parse(){
    if ( T == int ) {
      return int.parse( value ) as T;
    } else if ( T == double ) {
      return double.parse( value ) as T;
    }

    throw UnimplementedError('Método parse no implementado en el tipo de dato $T');
  }
  // -----------------------------------------------------
  // Override validator to handle validating a given input value.
  @override
  FormNumError? validator(String? value ) {
    if ( isOptional && value == '' ) return null;

    if ( value == null ) return FormNumError.empty;

    final validNum = num.tryParse( value.toString() );
    if ( validNum == null ) return FormNumError.invalid;
    if ( minValue != null &&  validNum < minValue!  ) return FormNumError.minValue;
    if ( maxValue != null &&  validNum > maxValue!  ) return FormNumError.maxValue;

    return null;
  }
  // -----------------------------------------------------
  /// Whether the [FormzInput] value is valid according to the overridden validator.
  /// 
  /// Returns true if validator returns null for the current [FormzInput] value and isPure == false. Returns false otherwise
  // @override
  // bool get isValid => !isPure && validator(value) == null;
  // -----------------------------------------------------
  @override
  String? get errorText {
    if ( isValid || isPure ) return null;

    switch ( displayError ) {
      case FormNumError.empty:
        return errorTextEmpty ?? 'Este campo es requerido';

      case FormNumError.invalid:
        return 'Valor numérico inválido';

      case FormNumError.minValue:
        return minErrorText ?? 'El mínimo permitido es $minValue';

      case FormNumError.maxValue:
        return maxErrorText ?? 'El máximo permitido es $maxValue';

      case null:
        return null;
    }
  }
  // -----------------------------------------------------
  @override
  List<Object?> get props => [ isPure, value, minValue, maxValue ];
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~