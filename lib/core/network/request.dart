import 'dart:convert';

import 'package:equatable/equatable.dart';

import 'request_method.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class Request extends Equatable {
  final String? id;
  final String path;
  final String? scheme;
  final String? host;

  final Map<String, String>? queryParameters;
  final Map<String, String>? headers;
  final Map<String, dynamic>? body;
  final RequestMethod method;
  final String expectedContentType;
  final bool authRequired;
  final bool revalidateToken;

  @override
  List<Object?> get props => [id, path, scheme, host, queryParameters, headers, body, method, expectedContentType, authRequired, revalidateToken];
  // -----------------------------------------------------
  /// Constructor for [Request].
  const Request({
    this.id,
    required this.path,
    this.scheme,
    this.host,
    this.queryParameters,
    this.headers,
    this.body,
    this.method = RequestMethod.get,
    this.expectedContentType = 'application/json',
    this.authRequired = true,
    this.revalidateToken = true,
  });
  // -----------------------------------------------------
  Request copyWith({
    String? id,
    String? path,
    String? scheme,
    String? host,
    Map<String, String>? queryParameters,
    Map<String, String>? headers,
    Map<String, String>? body,
    RequestMethod? method,
    String? expectedContentType,
    bool? authRequired,
    bool? revalidateToken,
  }) {
    return Request(
      id                  : id                  ?? this.id,
      scheme              : scheme              ?? this.scheme,
      host                : host                ?? this.host,
      path                : path                ?? this.path,
      queryParameters     : queryParameters     ?? this.queryParameters,
      headers             : headers             ?? this.headers,
      body                : body                ?? this.body,
      method              : method              ?? this.method,
      expectedContentType : expectedContentType ?? this.expectedContentType,
      authRequired        : authRequired        ?? this.authRequired,
      revalidateToken     : revalidateToken     ?? this.revalidateToken,
    );
  }
  // -----------------------------------------------------
  Map<String, dynamic> toMap() {
    return {
      'path'                : path,
      'method'              : method.name,
      'expectedContentType' : expectedContentType,
      'authRequired'        : authRequired,
      if ( id != null )             'id'              : id,
      if ( scheme != null)          'scheme'          : scheme,
      if ( host != null)            'host'            : host,
      if ( queryParameters != null) 'queryParameters' : queryParameters,
      if ( headers != null)         'headers'         : headers,
      if ( body != null)            'body'            : body,
    };
  }
  // -----------------------------------------------------
  factory Request.fromMap(Map<String, dynamic> map) {
    return Request(
      id                  : map['id'],
      path                : map['path'] ?? '',
      scheme              : map['scheme'],
      host                : map['host'],
      queryParameters     : map['queryParameters'],
      headers             : map['headers'],
      body                : map['body'],
      method              : RequestMethod.fromString(map['method']),
      expectedContentType : map['expectedContentType'] ?? 'application/json',
      authRequired        : map['authRequired'] ?? true,
    );
  }
  // -----------------------------------------------------
  String toJson() => json.encode(toMap());
  // -----------------------------------------------------
  factory Request.fromJson(String source) => Request.fromMap(json.decode(source));
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
