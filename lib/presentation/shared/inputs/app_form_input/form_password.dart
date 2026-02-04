import 'app_form_input.dart';

// Define input validation errors
enum FormPasswordError { empty, length, passwordMismatch, missingNumber, missingUppercase, missingLowercase, missingSpecialChar }

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// Extend FormzInput and provide the input type and error type.
class FormPassword extends AppFormInput<String, FormPasswordError> {
  final int minLength;
  /// The password to match against.
  /// This is used to validate the password when the user is registering or changing their password.
  final String? matchingPassword;
  final bool checkNumber;
  final bool checkUppercase;
  final bool checkLowercase;
  final bool checkSpecialChar;
  final String? errorTextMinLength;
  final String? errorTextMatchingPassword;
  final String? errorTextMissingNumber;
  final String? errorTextMissingUppercase;
  final String? errorTextMissingLowercase;
  final String? errorTextMissingSpecialChar;
  // -----------------------------------------------------
  // Call super.pure to represent an unmodified form input.
  const FormPassword.pure({
    this.minLength = 7,
    this.matchingPassword,
    this.checkNumber = false,
    this.checkUppercase = false,
    this.checkLowercase = false,
    this.checkSpecialChar = false,
    this.errorTextMinLength,
    this.errorTextMatchingPassword,
    this.errorTextMissingNumber,
    this.errorTextMissingUppercase,
    this.errorTextMissingLowercase,
    this.errorTextMissingSpecialChar,
    super.value = '',
    super.errorTextEmpty,
    super.isOptional,
  }) : super.pure();

  // -----------------------------------------------------
  // Call super.dirty to represent a modified form input.
  const FormPassword.dirty({
    this.minLength = 7,
    this.matchingPassword,
    this.checkNumber = false,
    this.checkUppercase = false,
    this.checkLowercase = false,
    this.errorTextMinLength,
    this.checkSpecialChar = false,
    this.errorTextMatchingPassword,
    this.errorTextMissingNumber,
    this.errorTextMissingUppercase,
    this.errorTextMissingLowercase,
    this.errorTextMissingSpecialChar,
    super.value = '',
    super.errorTextEmpty,
    super.isOptional,
  }) : super.dirty();
  
  // -----------------------------------------------------
  /// Get errors if there is any.
  Set<FormPasswordError> getErrors([String? value]){
    value = value ?? this.value; // Use the provided value or the current value
    Set<FormPasswordError> errors = {}; // Clear previous errors

    // Validate the password based on the provided rules.
    if ( value.isEmpty || value.trim().isEmpty )                 errors.add( FormPasswordError.empty );
    if ( checkNumber && !RegExp(r'[0-9]').hasMatch(value) )      errors.add( FormPasswordError.missingNumber );
    if ( checkUppercase && !RegExp(r'[A-Z]').hasMatch(value) )   errors.add( FormPasswordError.missingUppercase );
    if ( checkLowercase && !RegExp(r'[a-z]').hasMatch(value) )   errors.add( FormPasswordError.missingLowercase );
    if ( checkSpecialChar && !RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value) ) errors.add( FormPasswordError.missingSpecialChar );
    if ( matchingPassword != null && value != matchingPassword ) errors.add( FormPasswordError.passwordMismatch );
    if ( value.isEmpty || value.length < minLength )             errors.add( FormPasswordError.length );
    
    return errors;
  }
  // -----------------------------------------------------
  // Override validator to handle validating a given input value.
  @override
  FormPasswordError? validator(String value) {
    if ( !isPure && matchingPassword != null && value != matchingPassword ) return FormPasswordError.passwordMismatch;
    if ( isOptional && value.trim().isEmpty ) return null;

    final errors = getErrors(value);

    if ( errors.isNotEmpty ) return errors.first;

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
  FormPassword copyWith({
    String? errorTextEmpty,
    String? matchingPassword,
    bool?   checkNumber,
    bool?   checkUppercase,
    bool?   checkLowercase,
    bool?   checkSpecialChar,
    String? errorTextMinLength,
    String? errorTextMatchingPassword,
    String? errorTextMissingNumber,
    String? errorTextMissingUppercase,
    String? errorTextMissingLowercase,
    String? errorTextMissingSpecialChar,
    String? value,
    int?    minLength,
    bool?  isOptional,
  } ){
    if ( isPure && ( value == this.value || value == null ) ) {
      return FormPassword.pure(
        errorTextEmpty              : errorTextEmpty              ?? this.errorTextEmpty,
        matchingPassword            : matchingPassword            ?? this.matchingPassword,
        checkNumber                 : checkNumber                 ?? this.checkNumber,
        checkUppercase              : checkUppercase              ?? this.checkUppercase,
        checkLowercase              : checkLowercase              ?? this.checkLowercase,
        errorTextMinLength          : errorTextMinLength          ?? this.errorTextMinLength,
        checkSpecialChar            : checkSpecialChar            ?? this.checkSpecialChar,
        errorTextMatchingPassword   : errorTextMatchingPassword   ?? this.errorTextMatchingPassword,
        errorTextMissingNumber      : errorTextMissingNumber      ?? this.errorTextMissingNumber,
        errorTextMissingUppercase   : errorTextMissingUppercase   ?? this.errorTextMissingUppercase,
        errorTextMissingLowercase   : errorTextMissingLowercase   ?? this.errorTextMissingLowercase,
        errorTextMissingSpecialChar : errorTextMissingSpecialChar ?? this.errorTextMissingSpecialChar,
        value                       : this.value,
        minLength                   : minLength                   ?? this.minLength,
        isOptional                  : isOptional                  ?? this.isOptional,
      );
    } 
    else {
      return FormPassword.dirty( 
        errorTextEmpty              : errorTextEmpty              ?? this.errorTextEmpty,
        matchingPassword            : matchingPassword            ?? this.matchingPassword,
        checkNumber                 : checkNumber                 ?? this.checkNumber,
        checkUppercase              : checkUppercase              ?? this.checkUppercase,
        checkLowercase              : checkLowercase              ?? this.checkLowercase,
        errorTextMinLength          : errorTextMinLength          ?? this.errorTextMinLength,
        checkSpecialChar            : checkSpecialChar            ?? this.checkSpecialChar,
        errorTextMatchingPassword   : errorTextMatchingPassword   ?? this.errorTextMatchingPassword,
        errorTextMissingNumber      : errorTextMissingNumber      ?? this.errorTextMissingNumber,
        errorTextMissingUppercase   : errorTextMissingUppercase   ?? this.errorTextMissingUppercase,
        errorTextMissingLowercase   : errorTextMissingLowercase   ?? this.errorTextMissingLowercase,
        errorTextMissingSpecialChar : errorTextMissingSpecialChar ?? this.errorTextMissingSpecialChar,
        value                       : value                       ?? this.value, 
        minLength                   : minLength                   ?? this.minLength,
        isOptional                  : isOptional                  ?? this.isOptional,
      );
    }
  }
  // -----------------------------------------------------
  @override
  FormPassword copyDirty({
    String? matchingPassword,
    String? errorTextEmpty,
    bool?   checkNumber,
    bool?   checkUppercase,
    bool?   checkLowercase,
    bool?   checkSpecialChar,
    String? errorTextMinLength,
    String? errorTextMatchingPassword,
    String? errorTextMissingNumber,
    String? errorTextMissingUppercase,
    String? errorTextMissingLowercase,
    String? errorTextMissingSpecialChar,
    String? value,
    int?    minLength,
    bool? isOptional,
  } ){
    return FormPassword.dirty( 
      errorTextEmpty              : errorTextEmpty              ?? this.errorTextEmpty,
      matchingPassword            : matchingPassword            ?? this.matchingPassword,
      checkNumber                 : checkNumber                 ?? this.checkNumber,
      checkUppercase              : checkUppercase              ?? this.checkUppercase,
      checkLowercase              : checkLowercase              ?? this.checkLowercase,
      errorTextMinLength          : errorTextMinLength          ?? this.errorTextMinLength,
      checkSpecialChar            : checkSpecialChar            ?? this.checkSpecialChar,
      errorTextMatchingPassword   : errorTextMatchingPassword   ?? this.errorTextMatchingPassword,
      errorTextMissingNumber      : errorTextMissingNumber      ?? this.errorTextMissingNumber,
      errorTextMissingUppercase   : errorTextMissingUppercase   ?? this.errorTextMissingUppercase,
      errorTextMissingLowercase   : errorTextMissingLowercase   ?? this.errorTextMissingLowercase,
      errorTextMissingSpecialChar : errorTextMissingSpecialChar ?? this.errorTextMissingSpecialChar,
      value                       : value                       ?? this.value,
      minLength                   : minLength                   ?? this.minLength,
      isOptional                  : isOptional                  ?? this.isOptional,
    ); 
  }
  // -----------------------------------------------------
  @override
  String? get errorText{
    if ( isValid || isPure ) return null;

    switch ( displayError ){
      case FormPasswordError.empty              : return errorTextEmpty ?? 'La contraseña es requerida';
      case FormPasswordError.length             : return errorTextMinLength ?? 'Mínimo de $minLength caracteres';
      case FormPasswordError.missingNumber      : return errorTextMissingNumber ?? 'Al menos un número';
      case FormPasswordError.missingUppercase   : return errorTextMissingUppercase ?? 'Al menos una letra mayúscula';
      case FormPasswordError.missingLowercase   : return errorTextMissingLowercase ?? 'Al menos una letra minúscula';
      case FormPasswordError.missingSpecialChar : return errorTextMissingSpecialChar ?? 'Al menos un carácter especial';
      case FormPasswordError.passwordMismatch   : return errorTextMatchingPassword ?? 'Las contraseñas no coinciden';
      case null                                 : return null;
    }
  }
  // -----------------------------------------------------

}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~