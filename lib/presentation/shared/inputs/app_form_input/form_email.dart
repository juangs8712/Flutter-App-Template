import 'app_form_input.dart';

// Define input validation errors
enum FormEmailError { empty, format }

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// Extend FormzInput and provide the input type and error type.
class FormEmail extends AppFormInput<String, FormEmailError> {
  static final RegExp emailRegExp = RegExp(
    // r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+"
    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9-]+(?:\.[a-zA-Z0-9-]+)*\.[a-zA-Z]{2,}$",
  );

  // -----------------------------------------------------
  // Call super.pure to represent an unmodified form input.
  const FormEmail.pure({
    super.value = '',
    super.errorTextEmpty,
    super.isOptional = false,
  }) : super.pure();

  // -----------------------------------------------------
  // Call super.dirty to represent a modified form input.
  const FormEmail.dirty({
    super.value = '',
    super.errorTextEmpty,
    super.isOptional = false,
  }) : super.dirty();

  // -----------------------------------------------------
  // Override validator to handle validating a given input value.
  @override
  FormEmailError? validator(String value) {
    if (isOptional && value.trim().isEmpty) return null;

    if (value.trim().isEmpty) return FormEmailError.empty;
    if (!emailRegExp.hasMatch(value)) return FormEmailError.format;

    return null;
  }

  // -----------------------------------------------------
  /// Whether the [FormzInput] value is valid according to the overridden validator.
  ///
  /// Returns true if validator returns null for the current [FormzInput] value and isPure == false. Returns false otherwise
  // @override
  // bool get isValid => !isPure && validator(value) == null;
  // -----------------------------------------------------
  // Make a copyWith method.
  @override
  FormEmail copyWith({
    String? value,
    String? errorTextEmpty,
    bool? isOptional,
  }) {
    if (isPure && (value == this.value || value == null)) {
      return FormEmail.pure(
        value: this.value,
        errorTextEmpty: errorTextEmpty,
        isOptional: isOptional ?? this.isOptional,
      );
    } else {
      return copyDirty(
        value: value ?? this.value,
        errorTextEmpty: errorTextEmpty,
        isOptional: isOptional,
      );
    }
  }

  // -----------------------------------------------------
  @override
  FormEmail copyDirty({
    String? value,
    int? minLength,
    String? errorTextEmpty,
    bool? isOptional,
  }) {
    return FormEmail.dirty(
      value: value ?? this.value,
      errorTextEmpty: errorTextEmpty ?? this.errorTextEmpty,
      isOptional: isOptional ?? this.isOptional,
    );
  }
  // -----------------------------------------------------

  @override
  String? get errorText {
    if (isValid || isPure) return null;

    return displayError?.errorText;
  }

  // -----------------------------------------------------
}

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
extension on FormEmailError {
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