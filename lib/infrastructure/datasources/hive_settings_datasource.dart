import 'package:hive_ce_flutter/hive_ce_flutter.dart';


import '../../core/utilities/app_const.dart';
import '../../domain/repositories/settings_repository.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
final class HiveSettingsDataSource implements SettingsRepository {
  static final HiveSettingsDataSource _instance = HiveSettingsDataSource._internal();
  late final Box _box;

  // Constructor privado
  HiveSettingsDataSource._internal();

  // -----------------------------------------------------
  // Devuelve la instancia única
  factory HiveSettingsDataSource() {
    return _instance;
  }

  // -----------------------------------------------------
  @override
  Future<void> init() async {
    _box = await Hive.openBox(AppConst.settingsBox);
  }

  // -----------------------------------------------------
  @override
  Future<void> save<T>(String key, T value) async {
    await _box.put(key, value);
  }

  // -----------------------------------------------------
  @override
  T? get<T>(String key, {T? defaultValue}) {
    final value = _box.get(key, defaultValue: defaultValue) as T?;
    return value ?? defaultValue;
  }

  // -----------------------------------------------------
  @override
  Future<void> delete(String key) async {
    await _box.delete(key);
  }

  // -----------------------------------------------------
  @override
  Future<void> clear() async {
    await _box.clear();
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~