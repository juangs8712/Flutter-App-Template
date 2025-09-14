
import 'dart:io';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show TextInputFormatter;

import 'package:go_router/go_router.dart';

import '../../app_router/app_router.dart';
import '../inputs/inputs.dart';

part 'simple_dialog.dart';
part 'error_dialog.dart';
part 'input_dialog.dart';
part 'fullscreen_dialog.dart';
part 'snackbar.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
enum UsagePlatformDialogType{
  /// Usa la plataforma nativa para mostrar los diálogos (iOS/MacOS: Cupertino, Android/otros: Material)
  native,

  /// Fuerza el uso de los diálogos estilo Cupertino (iOS)
  cupertino,

  /// Fuerza el uso de los diálogos estilo Material (Android)
  material;
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// Esta clase expone implementaciones básicas globales para los siguientes
/// diálogos [showSimpleDialog], [showErrorDialog], [showFullScreenDialog], [showInputDialog] y [showSnackbar].
///
/// Implementada como Singleton.
///
/// 
/// {@template usagePlatformDialogType}
/// ### Selección de plataforma de diálogos
/// El tipo de diálogo que se muestra en la aplicación puede ser controlado mediante la propiedad [usagePlatformDialogType]:
/// - [UsagePlatformDialogType.native]: Usa la plataforma nativa (iOS/MacOS: Cupertino, Android/otros: Material)
/// - [UsagePlatformDialogType.cupertino]: Fuerza el uso de diálogos estilo Cupertino
/// - [UsagePlatformDialogType.material]: Fuerza el uso de diálogos estilo Material
///
/// Por defecto, el valor es [UsagePlatformDialogType.native].
///
/// Puedes modificar el tipo de diálogo globalmente así:
/// ```dart
/// UsageDialogs().usagePlatformDialogType = UsagePlatformDialogType.cupertino;
/// ```
/// 
/// ## NOTA ##
/// El objetivo de [usagePlatformDialogType] es configurar el tipo de diálogo a utilizar
/// cuando se inicializa la aplicación. Esta función no implementa ningún manejador de estado.
/// {@endtemplate}
/// 
class UsageDialogs with SimpleDialogMixin, InputDialogMixin, ErrorDialogMixin, FullScreenDialogMixin, SnackbarMixin {
	UsageDialogs._internal();
	static final UsageDialogs _instance = UsageDialogs._internal();
  
  /// Retorna una instancia única de [UsageDialogs].
  /// 
  /// Uso:
  /// ```dart
  /// UsageDialogs().simpleDialog(...);
  /// ```
	factory UsageDialogs() => _instance;

  // -----------------------------------------------------
  /// {@macro usagePlatformDialogType}
  set usagePlatformDialogType(UsagePlatformDialogType type) {
    _usagePlatformDialogType = type;
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// Variable global para controlar el tipo de plataforma de los diálogos.
UsagePlatformDialogType _usagePlatformDialogType = UsagePlatformDialogType.native;

// -----------------------------------------------------
/// Determina si se debe mostrar un diálogo estilo Cupertino.
///
/// - Si el tipo es [UsagePlatformDialogType.cupertino], retorna true.
/// - Si el tipo es [UsagePlatformDialogType.native], retorna true solo en iOS o MacOS.
/// - Si el tipo es [UsagePlatformDialogType.material], retorna false.
bool get _showCupertinoDialog {
  switch (_usagePlatformDialogType) {
    case UsagePlatformDialogType.cupertino:
      return true;
    case UsagePlatformDialogType.native:
      return Platform.isIOS || Platform.isMacOS;
    case UsagePlatformDialogType.material:
      return false;
  }
}
// -----------------------------------------------------