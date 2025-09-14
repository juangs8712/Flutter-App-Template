
import 'package:flutter/services.dart' show PlatformException;

import 'bad_request_exception.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
mixin HandleExceptionMixin{
  // -----------------------------------------------------
  BadRequestException handleException(
    Object e, {
    String name = 'HandleExceptionMixin',
  }) {
    if (e is BadRequestException) {
      return e;
    }
    
    if ( e is PlatformException ){
      return BadRequestException(
        message: e.message ?? 'PlatformException',
        name: name,
        code: e.code,
      );
    } 
    
    return BadRequestException(
      message: e.toString(),
      name: name,
      isOperational: false,
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~