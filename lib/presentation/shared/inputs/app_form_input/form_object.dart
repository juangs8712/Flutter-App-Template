import 'app_form_input.dart';

// Define input validation errors
enum FormObjectError { empty }

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// Extend FormzInput and provide the input type and error type.
class FormObject<T extends Object> extends AppFormInput<T?, FormObjectError> {
  // -----------------------------------------------------
  // Call super.pure to represent an unmodified form input.
  const FormObject.pure({
    super.value,
    super.errorTextEmpty,
    super.isOptional,
  }) : super.pure();
  // -----------------------------------------------------
  // Call super.dirty to represent a modified form input.
  const FormObject.dirty({
    super.value,
    super.errorTextEmpty,
    super.isOptional,
  }) : super.dirty();

  // -----------------------------------------------------
  // Make a copyWith method.
  @override
  FormObject<T> copyWith({
    T? value,
    String? errorTextEmpty,
    bool? isOptional,
  }) {
    if (isPure && (value == this.value || value == null)) {
      return FormObject.pure(
        value: this.value,
        errorTextEmpty: errorTextEmpty ?? this.errorTextEmpty,
        isOptional: isOptional ?? this.isOptional,
      );
    } else {
      return FormObject.dirty(
        value: value ?? this.value,
        errorTextEmpty: errorTextEmpty ?? this.errorTextEmpty,
        isOptional: isOptional ?? this.isOptional,
      );
    }
  }

  // -----------------------------------------------------
  @override
  FormObject<T> copyDirty({
    T? value,
    String? errorTextEmpty,
    bool? isOptional,
  }) {
    return FormObject.dirty(
      value: value ?? this.value,
      errorTextEmpty: errorTextEmpty ?? this.errorTextEmpty,
      isOptional: isOptional ?? this.isOptional,
    );
  }

  // -----------------------------------------------------
  // Override validator to handle validating a given input value.
  @override
  FormObjectError? validator(Object? value) {
    if ( value == null && isOptional ) return null;

    if (value == null ) return FormObjectError.empty;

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
    if (displayError == FormObjectError.empty) return errorTextEmpty ?? 'Este campo es requerido';

    return null;
  }

  // -----------------------------------------------------
  @override
  String toString() => value.toString();
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~