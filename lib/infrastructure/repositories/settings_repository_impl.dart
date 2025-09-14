import '../../domain/repositories/settings_repository.dart';
import '../datasources/hive_settings_datasource.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class SettingsRepositoryImpl extends SettingsRepository {
  final HiveSettingsDataSource _dataSource = HiveSettingsDataSource();

  SettingsRepositoryImpl();

  // -----------------------------------------------------
  @override
  Future<void> clear() async => _dataSource.clear();
  // -----------------------------------------------------
  @override
  Future<void> delete(String key) => _dataSource.delete(key);
  // -----------------------------------------------------
  @override
  T? get<T>(String key, {T? defaultValue}) => _dataSource.get(key, defaultValue: defaultValue);
  // -----------------------------------------------------
  @override
  Future<void> init() async => _dataSource.init();

  @override
  Future<void> save<T>(String key, T value) async => _dataSource.save(key, value);
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~