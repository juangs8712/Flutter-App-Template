part of 'message_handling.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// Clase base abstracta para estados que contienen mensajes y su tipo.
///
/// Proporciona los campos `message` y `messageType` para manejar mensajes
/// informativos, de error, advertencia, etc. en los estados de un Bloc o Cubit.
abstract class MessageState {
  /// Mensaje a mostrar (puede ser error, info, advertencia, etc).
  final String message;
  /// Tipo de mensaje asociado al estado.
  final MessageType messageType;

  /// Constructor constante.
  const MessageState({required this.message, required this.messageType});

  /// Devuelve una copia del estado con los valores modificados.
  MessageState copyWith({ String? message, MessageType? messageType });
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// Mixin para facilitar la implementación de estados con mensajes.
///
/// Permite que una clase implemente la interfaz de BlocMessageState sin
/// necesidad de redefinir todos los métodos.
mixin MessageStateMixin implements MessageState {}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// Tipos de mensaje que puede manejar un estado.
enum MessageType {
  /// Sin mensaje.
  none,
  /// Mensaje informativo.
  info,
  /// Mensaje de error.
  error,
  /// Mensaje de advertencia.
  warning;

  // -----------------------------------------------------
  bool get isNone    => this == MessageType.none;
  bool get isError   => this == MessageType.error;
  bool get isInfo    => this == MessageType.info;
  bool get isWarning => this == MessageType.warning;
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~