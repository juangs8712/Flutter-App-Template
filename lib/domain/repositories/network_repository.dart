import 'package:dartz/dartz.dart';

import '../../core/errors/errors.dart';
import '../../core/network/request.dart';
import '../../core/network/response.dart';
import '../../core/network/upload_request.dart';

export '../../core/errors/errors.dart';
export '../../core/network/network.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
typedef OnUnauthorizedLogout = void Function();
typedef OnRevalidateToken = Future<void> Function();
typedef OnGetAccessToken = Future<String> Function();
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
abstract class NetworkRepository {
  /// Default scheme for constructing URIs.
  String get defaultHost;
  String get defaultScheme => 'https';
  String get unauthorizedStatusCode => '401';

  OnGetAccessToken? onGetAccessToken;
  OnUnauthorizedLogout? onUnauthorizedLogout;
  OnRevalidateToken? onRevalidateToken;

  NetworkRepository({ this.onGetAccessToken, this.onUnauthorizedLogout, this.onRevalidateToken });

  Future<Either<BadRequestException, Response>> get( Request request );
  Future<Either<BadRequestException, Response>> post( Request request );
  Future<Either<BadRequestException, Response>> put( Request request );
  Future<Either<BadRequestException, Response>> patch( Request request );
  Future<Either<BadRequestException, Response>> delete( Request request );
  Future<Either<BadRequestException, Response>> upload( UploadRequest request );
  Future<Either<BadRequestException, Response>> execRequest( Request request );

  // -----------------------------------------------------
  /// Constructs a [Uri] using the provided [Request].
  ///
  /// If no scheme or host is provided in [Request], the default values are used.
  Uri getUri(Request request);
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~