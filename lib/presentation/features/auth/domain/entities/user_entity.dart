  
import 'package:equatable/equatable.dart';

import '../../../../../core/logging/app_logger.dart';
import 'role.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class UserEntity extends Equatable with AppLoggerMixin{
  final String id;
  final String name;
  final Role role;
  final String email;
  final String phone;

  @override
  List<Object?> get props => [ id, name, role, email, phone, ];

  // -----------------------------------------------------
  const UserEntity({
    this.id = '',
    this.name = '',
    this.role = Role.admin,
    this.email = '',
    this.phone = '',
  });
  // -----------------------------------------------------

  UserEntity copyWith({
    String? id,
    String? name,
    Role? role,
    String? email,
    String? phone,
  }) {
    return UserEntity(
      id               : id               ?? this.id,
      name             : name             ?? this.name,
      role             : role             ?? this.role,
      email            : email            ?? this.email,
      phone            : phone            ?? this.phone,
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~