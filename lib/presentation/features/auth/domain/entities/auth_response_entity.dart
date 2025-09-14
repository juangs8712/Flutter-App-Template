
import 'package:equatable/equatable.dart';

/// Representa la respuesta recibida tras un inicio de sesión exitoso.
///
/// Contiene el token de acceso y el token de refresco proporcionados por el backend.
/// Representa la respuesta recibida tras un inicio de sesión exitoso.
///
/// Contiene el token de acceso y el token de refresco proporcionados por el backend.
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class AuthResponseEntity extends Equatable {
  /// Token de acceso JWT para autenticación de peticiones.
  final String accessToken;
  /// Token de refresco para obtener nuevos tokens de acceso.
  final String refreshToken;

  @override
  List<Object?> get props => [accessToken, refreshToken];

  /// Crea una instancia de [AuthResponseEntity].
  ///
  /// [accessToken] es el token de acceso y [refreshToken] es el token de refresco.
  const AuthResponseEntity({required this.accessToken, required this.refreshToken});
  
  // -----------------------------------------------------
  /// Retorna una copia de este objeto con los valores actualizados.
  ///
  /// Si se proporciona un nuevo [accessToken] o [refreshToken], estos reemplazarán los valores actuales.
  AuthResponseEntity copyWith({
    String? accessToken,
    String? refreshToken,
  }) {
    return AuthResponseEntity(
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~