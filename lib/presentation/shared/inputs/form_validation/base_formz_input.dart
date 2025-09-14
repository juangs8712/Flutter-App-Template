part of '../inputs.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// [BaseFormzInput] is a base class for creating form inputs.
/// 
/// It extends [FormzInput] and provides a common interface for all form inputs.
/// 
/// It requires a type parameter T for the input value and a type parameter E for the error type.
/// 
/// It also provides a constructor for creating pure and dirty inputs.
/// 
/// It requires a value and an optional [errorTextEmpty] parameter.
abstract class BaseFormzInput<T, E> extends FormzInput<T, E>{
  final String? errorTextEmpty;
  
  const BaseFormzInput.pure({ required T value, this.errorTextEmpty }) : super.pure( value );
  const BaseFormzInput.dirty({ required T value, this.errorTextEmpty }) : super.dirty( value );

  String? get errorText;
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~