import 'app_form_input.dart';

// Define input validation errors
enum FormIterableError { empty, length }

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// Extend FormzInput and provide the input type and error type.
class FormIterable<T> extends AppFormInput<Iterable<T>, FormIterableError> {
  final int minLength;
  // -----------------------------------------------------
  // Call super.pure to represent an unmodified form input.
  const FormIterable.pure({
    this.minLength = 1,
    super.value = const [],
    super.errorTextEmpty,
    super.isOptional,
  }) : super.pure();
  // -----------------------------------------------------
  // Call super.dirty to represent a modified form input.
  const FormIterable.dirty({
    this.minLength = 1,
    super.value = const [],
    super.errorTextEmpty,
    super.isOptional,
  }) : super.dirty();

  // -----------------------------------------------------
  // Make a copyWith method.
  @override
  FormIterable<T> copyWith({
    int? minLength,
    Iterable<T>? value,
    String? errorTextEmpty,
    bool? isOptional,
  }) {
    if (isPure && (value == this.value || value == null)) {
      return FormIterable.pure(
        value: this.value,
        minLength: minLength ?? this.minLength,
        errorTextEmpty: errorTextEmpty ?? this.errorTextEmpty,
        isOptional: isOptional ?? this.isOptional,
      );
    } else {
      return copyDirty(
        value: value,
        minLength: minLength,
        errorTextEmpty: errorTextEmpty,
      );
    }
  }

  // -----------------------------------------------------
  @override
  FormIterable<T> copyDirty({
    int? minLength,
    Iterable<T>? value,
    String? errorTextEmpty,
    bool? isOptional,
  }) {
    return FormIterable.dirty(
      value: value ?? this.value,
      minLength: minLength ?? this.minLength,
      errorTextEmpty: errorTextEmpty ?? this.errorTextEmpty,
      isOptional: isOptional ?? this.isOptional,
    );
  }

  // -----------------------------------------------------
  // Override validator to handle validating a given input value.
  @override
  FormIterableError? validator(Iterable<T> value) {
    if (isOptional && value.isEmpty) return null;

    if (value.isEmpty) return FormIterableError.empty;
    if (value.length < minLength) return FormIterableError.length;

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
    if (isValid || isPure) return null;
    if (displayError == FormIterableError.empty) {
      return errorTextEmpty ?? 'Este campo es requerido';
    }
    if (displayError == FormIterableError.length) {
      return 'Mínimo de $minLength elementos';
    }

    return null;
  }

  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~