import '../../domain/entities/role.dart';
import '../../domain/entities/user_entity.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class UserModel extends UserEntity {
  // -----------------------------------------------------
  const UserModel({
    super.id,
    super.name,
    super.role,
    super.email,
    super.phone,
  });
  // -----------------------------------------------------
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      role: Role.fromString(json['role']),
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
    );
  }
  // -----------------------------------------------------
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'role': role.name,
      'email': email,
      'phone': phone,
    };
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~