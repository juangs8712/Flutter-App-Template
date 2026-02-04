import 'app_form_input.dart';

// Define input validation errors
enum FormStringError { empty, length }

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// Extend FormzInput and provide the input type and error type.
class FormString extends AppFormInput<String, FormStringError> {
  final int minLength;
  // -----------------------------------------------------
  // Call super.pure to represent an unmodified form input.
  const FormString.pure({
    this.minLength = 1,
    super.value = '',
    super.errorTextEmpty,
    super.isOptional,
  }) : super.pure();
  // -----------------------------------------------------
  // Call super.dirty to represent a modified form input.
  const FormString.dirty({
    this.minLength = 1,
    super.value = '',
    super.errorTextEmpty,
    super.isOptional,
  }) : super.dirty();

  // -----------------------------------------------------
  // Make a copyWith method.
  @override
  FormString copyWith({
    String? value,
    int? minLength,
    String? errorTextEmpty,
    bool? isOptional,
  }) {
    if (isPure && (value == this.value || value == null)) {
      return FormString.pure(
        value: this.value,
        minLength: minLength ?? this.minLength,
        errorTextEmpty: errorTextEmpty ?? this.errorTextEmpty,
        isOptional: isOptional ?? this.isOptional,
      );
    } else {
      return FormString.dirty(
        value: value ?? this.value,
        minLength: minLength ?? this.minLength,
        errorTextEmpty: errorTextEmpty ?? this.errorTextEmpty,
        isOptional: isOptional ?? this.isOptional,
      );
    }
  }

  // -----------------------------------------------------
  @override
  FormString copyDirty({
    String? value,
    int? minLength,
    String? errorTextEmpty,
    bool? isOptional,
  }) {
    return FormString.dirty(
      value: value ?? this.value,
      minLength: minLength ?? this.minLength,
      errorTextEmpty: errorTextEmpty ?? this.errorTextEmpty,
      isOptional: isOptional ?? this.isOptional,
    );
  }

  // -----------------------------------------------------
  // Override validator to handle validating a given input value.
  @override
  FormStringError? validator(String value) {
    if (isOptional && value.trim().isEmpty) return null;

    if (value.isEmpty || value.trim().isEmpty) return FormStringError.empty;
    if (value.length < minLength) return FormStringError.length;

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
    if (isValid || isPure) return null;
    if (displayError == FormStringError.empty) {
      return errorTextEmpty ?? 'Este campo es requerido';
    }
    if (displayError == FormStringError.length) {
      return 'Mínimo de $minLength caracteres';
    }

    return null;
  }

  // -----------------------------------------------------
  @override
  String toString() => value;
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~