import 'dart:async';
import 'dart:developer' as developer;

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// A utility class for logging messages using the `dart:developer` library.
///
class AppLogger {
  static void log(
    List<String> messages,
    {
    required String name, // Ahora se requiere el nombre para el log estático
    DateTime? time,
    int? sequenceNumber,
    int level = 0,
    Zone? zone,
    Object? error,
    StackTrace? stackTrace,
    String? functionName,
  }) {
    developer.log('~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~', name: name);
    if (functionName != null) {
      developer.log(functionName, name: name);
    }

    for (var message in messages) {
      developer.log(
        message,
        name: name,
        time: time,
        sequenceNumber: sequenceNumber,
        level: level,
        zone: zone,
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// A mixin that provides a logging utility for debug mode using the `dart:developer` library.
///
mixin AppLoggerMixin on Object {
  // -----------------------------------------------------
  void log(
    {
    List<String>? messages,
    DateTime? time,
    int? sequenceNumber,
    int level = 0,
    String? name,
    Zone? zone,
    Object? error,
    StackTrace? stackTrace,
  }) {
    final logName = name ?? runtimeType.toString();
    final functionName = StackTrace.current.toString().split('\n')[1].trim();

    AppLogger.log(
      messages ?? [ toString() ],
      name           : logName,
      time           : time,
      sequenceNumber : sequenceNumber,
      level          : level,
      zone           : zone,
      error          : error,
      stackTrace     : stackTrace,
      functionName   : functionName,
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~