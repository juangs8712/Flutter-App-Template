
import 'package:http/http.dart' as http;

import '../../core/network/request.dart';
import '../../core/network/response.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class HttpAdapter {
  // -----------------------------------------------------
  /// Converts an HTTP response into a [Response] object.
  static Response fromHttpResponse(http.Response response, {Request? request}) {
    return Response(
      response.bodyBytes,
      statusCode : response.statusCode,
      body       : response.body,
      headers    : response.headers,
      request    : request,
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~