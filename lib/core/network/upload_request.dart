import 'package:equatable/equatable.dart';


import 'file_payload.dart';
import 'request_method.dart';
import 'request.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class UploadRequest extends Request with EquatableMixin {
  final List<FilePayload> files;

  @override
  List<Object?> get props => [...super.props, files];

  // -----------------------------------------------------
  const UploadRequest({
    required this.files,
    required super.path,
    super.id,
    super.scheme,
    super.host,
    super.queryParameters,
    super.headers,
    super.body,
    super.expectedContentType,
    super.authRequired,
    super.revalidateToken,
  }): super(method: RequestMethod.upload);
  // -----------------------------------------------------

  @override
  UploadRequest copyWith({
    String? id,
    String? path,
    String? scheme,
    String? host,
    Map<String, String>? queryParameters,
    Map<String, String>? headers,
    Map<String, String>? body,
    String? expectedContentType,
    bool? authRequired,
    bool? revalidateToken,
    RequestMethod? method, // must match base
    List<FilePayload>? files,
  }) {
    return UploadRequest(
      files               : files               ?? this.files,
      id                  : id                  ?? this.id,
      path                : path                ?? this.path,
      scheme              : scheme              ?? this.scheme,
      host                : host                ?? this.host,
      queryParameters     : queryParameters     ?? this.queryParameters,
      headers             : headers             ?? this.headers,
      body                : body                ?? this.body,
      expectedContentType : expectedContentType ?? this.expectedContentType,
      authRequired        : authRequired        ?? this.authRequired,
      revalidateToken     : revalidateToken     ?? this.revalidateToken,
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~