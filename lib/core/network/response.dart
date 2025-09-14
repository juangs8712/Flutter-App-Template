import 'dart:typed_data';

import 'package:flutter/widgets.dart';

import 'package:equatable/equatable.dart';

import 'request.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class Response extends Equatable {
  final Uint8List bodyBytes;
  final int statusCode;
  final String body;
  final Request? request;
  final Map<String, String> headers;
  
  @override
  List<Object?> get props => [
    bodyBytes,
    statusCode,
    body,
    request,
    headers,
  ];
  // -----------------------------------------------------
  const Response(
    this.bodyBytes,
    {
      required this.statusCode,
      required this.body,
      this.request,
      this.headers = const {},
    }
  );
  // -----------------------------------------------------
  factory Response.empty() {
    return Response(
      Uint8List(0),
      statusCode: 204,
      body: '',
    );
  }
  // -----------------------------------------------------
  Response copyWith({
    Uint8List? bodyBytes,
    int? statusCode,
    String? body,
    ValueGetter<Request?>? request,
    Map<String, String>? headers,
  }) {
    return Response(
      bodyBytes ?? this.bodyBytes,
      statusCode : statusCode ?? this.statusCode,
      body       : body       ?? this.body,
      request    : request    != null ? request() : this.request,
      headers    : headers    ?? this.headers,
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~