import 'dart:async';
import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../../core/logging/app_logger.dart';
import '../../domain/repositories/network_repository.dart';
import '../adapters/http_adapter.dart';

const String _unauthorizedStatusCode = '401';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// A service class for handling HTTP requests with support for different HTTP methods.
/// This class is implemented as a singleton and uses the `http` package for making requests.
/// It also integrates error handling using the `Either` type and custom exceptions.
class HttpService extends NetworkRepository with HandleExceptionMixin, AppLoggerMixin {

  /// Default host for constructing URIs.
  @override
  final String defaultHost = 'api.app.aifink.es';

  Completer<bool>? _revalidatingTokenCompleter;

  // -----------------------------------------------------

  /// Sends a request using the specified [RequestMethod] and [Request].
  ///
  /// Returns an [Either] containing an [http.Response] on success or an [BadRequestException] on failure.
  @override
  Future<Either<BadRequestException, Response>> execRequest(Request request,) async {
    try {
      if ( request.method.isUpload && request is UploadRequest ) {
        return upload(request);
      }
      final url = getUri( request );
      final body = jsonEncode(request.body);
      final headers = {
          ..._getHeaders( request.authRequired ),
          ...?request.headers,
        };
      
      http.Response resp;
      
      switch ( request.method ) {
        case RequestMethod.get:
          resp = await http.get(url, headers: headers);
          break;
        case RequestMethod.post:
          resp = await http.post(url, headers: headers, body: body );
          break;
        case RequestMethod.put:
          resp = await http.put(url, headers: headers, body: body );
          break;
        case RequestMethod.patch:
          resp = await http.patch(url, headers: headers, body: body );
          break;
        case RequestMethod.delete:
          resp = await http.delete(url, headers: headers, body: body );
          break;
        case RequestMethod.upload:
          if (request is! UploadRequest ) {
            throw const BadRequestException(
              code: '400',
              name: 'HttpService.execRequest',
              message: 'UploadRequest expected for HttpMethod.upload.',
              isOperational: true,
            );
          }
          return upload(request);
      }

      if ( resp.statusCode >= 400 ) {
        return Right( await validateResponse( resp, request ) );
      }

      return Right( HttpAdapter.fromHttpResponse(resp, request: request) );
    } catch (e) {
      if ( e is BadRequestException ) rethrow;
      
      // final either = await checkInternetAccess();
      // if ( either.isLeft ) throw Left(either.left);
      throw handleException(e, name: 'HttpService.${request.method.name}');
    }
  }

  // -----------------------------------------------------
  /// Sends a DELETE request to the specified [Request].
  ///
  /// Returns an [Either] containing an [http.Response] on success or an [BadRequestException] on failure.
  @override
  Future<Either<BadRequestException, Response>> delete(Request request) async => execRequest(request.copyWith(method: RequestMethod.delete));
  // -----------------------------------------------------
  /// Sends a GET request to the specified [Request].
  ///
  /// Returns an [Either] containing an [http.Response] on success or an [BadRequestException] on failure.
  @override
  Future<Either<BadRequestException, Response>> get(Request request) async => execRequest(request.copyWith(method: RequestMethod.get));
  // -----------------------------------------------------
  /// Sends a POST request to the specified [Request].
  ///
  /// Returns an [Either] containing an [http.Response] on success or an [BadRequestException] on failure.
  @override
  Future<Either<BadRequestException, Response>> post(Request request) async => execRequest(request.copyWith(method: RequestMethod.post));
  // -----------------------------------------------------
  /// Sends a PUT request to the specified [Request].
  ///
  /// Returns an [Either] containing an [http.Response] on success or an [BadRequestException] on failure.
  @override
  Future<Either<BadRequestException, Response>> put(Request request) async => execRequest(request.copyWith(method: RequestMethod.put));
  // -----------------------------------------------------
  /// Sends a PATCH request to the specified [Request].
  ///
  /// Returns an [Either] containing an [http.Response] on success or an [BadRequestException] on failure.
  @override
  Future<Either<BadRequestException, Response>> patch(Request request) async => execRequest(request.copyWith(method: RequestMethod.patch));
  // -----------------------------------------------------
  @override
  Future<Either<BadRequestException, Response>> upload( UploadRequest request ) async {
    try {
    
      final files = request.files;
      if ( files.isEmpty ) {
        throw const BadRequestException(
          code          : '400',
          name          : 'HttpService.uploadFiles',
          message       : 'AppL10n().http_file_undefined',
          isOperational : true,
        );
      }
      
      final url = getUri( request );
      final multipartRequest = http.MultipartRequest( 'POST', url );
      multipartRequest.headers.addAll( {
        // 'Content-Type' : 'multipart/form-data;',
        'Authorization' : 'Bearer ${onGetAccessToken?.call()}',
      } );

      // log( url.toString() );
      // agregar los archivos a la multipartRequest
      for (var file in files) { 
        http.MultipartFile multipartFile;
        if ( file.fileBytes == null ) {
          multipartFile = await http.MultipartFile.fromPath( 'file', file.filePath );
        } else {
          multipartFile = http.MultipartFile.fromBytes( 'file', file.fileBytes!,
            filename: file.fileName,
          );
        }
        // agregar el archivo a la multipartRequest.
        multipartRequest.files.add( multipartFile );
      }

      // si el body contiene algun campo, se agrega a los fields de la request
      if ( request.body != null && request.body!.isNotEmpty ) {
        final fields = request.body!.entries.map(( e ) => MapEntry( e.key, e.value.toString() ) );
        multipartRequest.fields.addEntries( fields );
      }

      final streamResponse = await multipartRequest.send();

      final response = await http.Response.fromStream(streamResponse);

      return Right( HttpAdapter.fromHttpResponse(response, request: request) );

    } catch (e) {
      // final either = await checkInternetAccess();
      // if ( either.isLeft ) throw Left(either.left);
      throw handleException(e, name: 'HttpService.${request.method.name}');
    }
  }

  // -----------------------------------------------------
  /// Constructs the headers for an HTTP request.
  ///
  /// If [tokenRequired] is `true`, the authentication token is included in the headers.
  Map<String, String> _getHeaders(bool tokenRequired) {
    final data = <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',
      if (tokenRequired) 'Authorization': 'Bearer ${onGetAccessToken?.call()}',
    };

    return data;
  }
  // -----------------------------------------------------
  Future<Response> validateResponse( http.Response response, Request params ) async {
    try {
      final respContentType = response.headers['content-type'] ?? '';

      // ****************************************************
      // *** Caso en el cual no se encuentre la url. ***
      // *** Esto deberia suceder solo en desarrollo. ***
      // ****************************************************
      if ( response.statusCode == 404 && respContentType.contains('text/html') ) {
        throw BadRequestException(
          code          : response.statusCode.toString(),
          name          : response.request?.url.toString() ?? '',
          message       : 'Recurso <${ params.path }> no encontrado. Por favor, contacte con soporte técnico.',
          isOperational : true,
        );
      }

      // ****************************************************
      // *** Unauthorized and token revalidation ***
      // ****************************************************
      if ( response.statusCode == 401 ) {
        log(
          messages:[
            'URL: ${response.request?.url.toString()}',
            'Method: ${response.request?.method.toString()}',
            'Headers: ${response.request?.headers.toString()}',
            'Response Body: ${response.body}',
          ]
        );
        // Si se proporciona un callback para revalidar el token, se intenta revalidar.
        if ( onRevalidateToken != null && params.revalidateToken ) {
          final isValid = await _revalidatingToken();

          // Si la revalidación del token fue exitosa, se vuelve a intentar la solicitud original.
          if ( isValid ) {
            final resp = await execRequest(params.copyWith(
              revalidateToken: false, // evitar revalidar el token nuevamente
            ));

            if ( resp.isRight() ) return resp.getOrElse(() => Response.empty());
          }
        }
        onUnauthorizedLogout?.call();
        
        throw BadRequestException(
          code          : _unauthorizedStatusCode,
          name          : response.request?.url.toString() ?? '',
          message       : 'Token de autenticación inválido o expirado. Por favor, inicie sesión nuevamente.',
          isOperational : true,
        );
      }

      // ****************************************************
      // *** Comprobar el contentType ***
      // ****************************************************
      if ( !(respContentType.contains(params.expectedContentType)) ) {
        throw BadRequestException(
          code          : response.statusCode.toString(),
          name          : response.request?.url.toString() ?? '',
          message       : 'Response-content-type: $respContentType unexpected.\n Expected contentType ${params.expectedContentType}',
          isOperational : false,
        );
      }
      return HttpAdapter.fromHttpResponse(response, request: params);
    } catch (e) {
      if ( e is BadRequestException ) rethrow;
       
      return HttpAdapter.fromHttpResponse(response, request: params);
    }
  }
  // -----------------------------------------------------
  @override
  Uri getUri(Request request) {
    final uri = Uri(
      scheme : request.scheme ?? defaultScheme,
      host   : request.host ?? defaultHost,
      path   : request.path,
      queryParameters: request.queryParameters,
    );
    return uri;
  }
  // -----------------------------------------------------
  Future<bool> _revalidatingToken() async {
    if ( onRevalidateToken == null) {
      return false;
    }

    // Si ya hay una revalidación en curso, se retorna el futuro existente.
    if (_revalidatingTokenCompleter != null) {
      return _revalidatingTokenCompleter!.future;
    }

    // crear un nuevo Completer para la revalidación del token
    _revalidatingTokenCompleter = Completer<bool>();

    // llamar a la función de revalidación del token
    onRevalidateToken!().then(
      (_) {
        _revalidatingTokenCompleter!.complete(true);
        _revalidatingTokenCompleter = null;
      },
      onError: (_) {
        _revalidatingTokenCompleter!.complete(false);
      _revalidatingTokenCompleter = null;
      },
    );

    return _revalidatingTokenCompleter!.future;
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~