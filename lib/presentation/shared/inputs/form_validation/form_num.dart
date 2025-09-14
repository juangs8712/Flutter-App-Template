part of '../inputs.dart';

// Define input validation errors
enum FormNumError { empty, invalid, minValue, maxValue, }

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// Extend FormzInput and provide the input type and error type.
class FormNum<T extends num> extends BaseFormzInput<String, FormNumError> with EquatableMixin {
  final T? minValue;
  final T? maxValue;
  final String? minErrorText;
  final String? maxErrorText;

  // -----------------------------------------------------
  // Call super.pure to represent an unmodified form input.
  const FormNum.pure({
    String? value,
    this.minValue,
    this.maxValue,
    this.minErrorText,
    this.maxErrorText,
    super.errorTextEmpty
  }) : super.pure( value: value ?? '');

  // -----------------------------------------------------
  // Call super.dirty to represent a modified form input.
  const FormNum.dirty({
    String? value,
    this.minValue,
    this.maxValue,
    this.minErrorText,
    this.maxErrorText,
    super.errorTextEmpty
  }) : super.dirty( value: value ?? '' );

  // -----------------------------------------------------
  // Make a copyWith method.
  FormNum<T> copyWith({
    String? value,
    T ? minValue,
    T ? maxValue,
    String? minErrorText,
    String? maxErrorText,
    String? errorTextEmpty,
  } ){
    if ( isPure && ( value == this.value || value == null ) ) {
      return FormNum.pure(
        value        : this.value,
        minValue     : minValue     ?? this.minValue,
        maxValue     : maxValue     ?? this.maxValue,
        minErrorText : minErrorText ?? this.minErrorText,
        maxErrorText : maxErrorText ?? this.maxErrorText,
        errorTextEmpty : errorTextEmpty ?? this.errorTextEmpty,
      );
    } 
    else {
      return FormNum.dirty( 
        value        : value        ?? this.value, 
        minValue     : minValue     ?? this.minValue,
        maxValue     : maxValue     ?? this.maxValue,
        minErrorText : minErrorText ?? this.minErrorText,
        maxErrorText : maxErrorText ?? this.maxErrorText,
        errorTextEmpty : errorTextEmpty ?? this.errorTextEmpty,
      );
    }
  }
  // -----------------------------------------------------
  FormNum<T> copyDirty({ 
    String? value,
    T ? minValue,
    T ? maxValue,
    String? minErrorText,
    String? maxErrorText,
    String? errorTextEmpty,
  } ){
    return FormNum.dirty( 
      value          : value          ?? this.value, 
      minValue       : minValue       ?? this.minValue,
      maxValue       : maxValue       ?? this.maxValue,
      minErrorText   : minErrorText   ?? this.minErrorText,
      maxErrorText   : maxErrorText   ?? this.maxErrorText,
      errorTextEmpty : errorTextEmpty ?? this.errorTextEmpty,
    ); 
  }
  // -----------------------------------------------------
  // Override validator to handle validating a given input value.
  @override
  FormNumError? validator(String value) {
    if ( value.isEmpty || value.trim().isEmpty ) return FormNumError.empty;

    final validNum = num.tryParse( value );
    if ( validNum == null ) return FormNumError.invalid;
    if ( minValue != null &&  validNum < minValue!  ) return FormNumError.minValue;
    if ( maxValue != null &&  validNum > maxValue!  ) return FormNumError.maxValue;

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