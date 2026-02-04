import 'package:formz/formz.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// [AppFormInput] is a base class for creating form inputs.
///
/// It extends [FormzInput] and provides a common interface for all form inputs.
///
/// It requires a type parameter T for the input value and a type parameter E for the error type.
///
/// It also provides a constructor for creating pure and dirty inputs.
///
/// It requires a value and an optional [errorTextEmpty] parameter.
abstract class AppFormInput<T, E> extends FormzInput<T, E> {
  final String? errorTextEmpty;
  final bool isOptional;

  // -----------------------------------------------------
  // Call super.pure to represent an unmodified form input.
  const AppFormInput.pure({
    required T value,
    this.isOptional = false,
    this.errorTextEmpty,
  }) : super.pure(value);
  // -----------------------------------------------------
  const AppFormInput.dirty({
    required T value,
    this.isOptional = false,
    this.errorTextEmpty,
  }) : super.dirty(value);
  // -----------------------------------------------------
  String? get errorText;
  // -----------------------------------------------------
  // Make a copyWith method.
  AppFormInput copyWith({T? value, String? errorTextEmpty, bool? isOptional});
  // -----------------------------------------------------
  AppFormInput copyDirty({
    T? value,
    String? errorTextEmpty,
    bool? isOptional,
  });
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~