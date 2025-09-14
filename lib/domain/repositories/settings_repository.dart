
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// Repositorio abstracto para la gestión de configuraciones y preferencias de la aplicación.
///
/// Permite inicializar el almacenamiento, guardar, obtener, eliminar y limpiar valores
/// asociados a claves específicas. Implementaciones concretas pueden usar almacenamiento
/// local, seguro o remoto según los requerimientos de la aplicación.
abstract class SettingsRepository {
  /// Inicializa el repositorio de configuraciones.
  ///
  /// Debe ser llamado antes de realizar cualquier operación de lectura o escritura.
  Future<void> init();

  /// Guarda un valor de tipo [T] asociado a la clave [key].
  ///
  /// Si la clave ya existe, su valor será sobrescrito.
  ///
  /// [key]: Clave única para identificar el valor.
  /// [value]: Valor a guardar.
  Future<void> save<T>(String key, T value);

  /// Obtiene el valor de tipo [T] asociado a la clave [key].
  ///
  /// Si la clave no existe, retorna [defaultValue] si se proporciona, o null.
  ///
  /// [key]: Clave única del valor a obtener.
  /// [defaultValue]: Valor por defecto si la clave no existe.
  T? get<T>(String key, {T? defaultValue});

  /// Elimina el valor asociado a la clave [key].
  ///
  /// Si la clave no existe, no realiza ninguna acción.
  ///
  /// [key]: Clave del valor a eliminar.
  Future<void> delete(String key);

  /// Elimina todos los valores almacenados en el repositorio de configuraciones.
  Future<void> clear();
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~