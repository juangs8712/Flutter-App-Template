
import 'dart:convert';


import 'bad_request_exception.dart';
import '../network/response.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
mixin HandleBadRequestMixin {
  // -----------------------------------------------------
  BadRequestException handleBadRequest( Response response,{ String? name }) {
    final body = jsonDecode( response.body );

    final message = body['message'] ?? 'Unknown error';
    final exception = BadRequestException(
      message : message,
      code    : response.statusCode.toString(),
      name    : name ?? 'handleBadRequest - Unknown request',
    );
    
    return exception;
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~