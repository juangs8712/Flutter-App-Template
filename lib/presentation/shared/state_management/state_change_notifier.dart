
import 'dart:async';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// Un mixin que proporciona utilidades para esperar cambios de estado en un flujo [Stream].
///
/// Este mixin está diseñado para ser usado en clases que exponen un [Stream] de estados,
/// permitiendo ejecutar una acción y esperar de forma asíncrona hasta que el siguiente estado sea emitido.
mixin StateChangeNotifierMixin<T> {
  /// El [Stream] que emite los estados a observar.
  Stream<T> get stream;

  /// Ejecuta [emitter], espera a que el [stream] emita un nuevo estado y completa el futuro.
  ///
  /// [emitter] es una función que debe disparar el cambio de estado.
  /// [duration] es el tiempo máximo a esperar antes de completar el futuro automáticamente (por defecto 500ms).
  ///
  /// Útil para pruebas o para sincronizar acciones dependientes de la emisión de un nuevo estado.
  Future<void> waitForNextState(
    void Function() emitter, {
    Duration? duration,
  }) async {
    final completer = Completer<void>();

    final subscription = stream.listen((newState) {
      completer.complete();
    });

    final timeOutDuration = duration ?? const Duration(milliseconds: 500);

    emitter();

    // Espera a que se complete el cambio de estado
    await completer.future.timeout(
      timeOutDuration,
      onTimeout: () {
        completer.complete();
      },
    );
    await subscription.cancel();
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~