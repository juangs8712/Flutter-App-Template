import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart' show immutable;


// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
@immutable
class BadRequestException with EquatableMixin {
  final String message;
  final String code;
  final String name;
  final bool isOperational;

  const BadRequestException({
    required this.message,
    this.code = '400',
    this.name = 'BadRequestException',
    this.isOperational = true,
  });
  // -----------------------------------------------------
  BadRequestException copyWith({
    String? code,
    String? name,
    String? message,
    bool? isOperational,
  }) {
    return BadRequestException(
      message       : message       ?? this.message,
      code          : code          ?? this.code,
      name          : name          ?? this.name,
      isOperational : isOperational ?? this.isOperational,
    );
  }
  // -----------------------------------------------------
  @override
  List<Object?> get props => [ code, name, message, isOperational,];
  // -----------------------------------------------------

  @override
  String toString() {
    return 'BadRequestException(message: $message, code: $code, name: $name, isOperational: $isOperational)';
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~