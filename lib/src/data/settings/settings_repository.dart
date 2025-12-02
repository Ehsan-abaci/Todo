import 'package:todo/src/data/settings/settings_local_data_source.dart';
import 'package:todo/src/core/exception/error_handler.dart';
import 'package:todo/src/core/exception/result.dart';

class SettingsRepository {
  final SettingsLocalDataSource _localDataSource;

  SettingsRepository(this._localDataSource);

  Future<Result<String?>> getSettingsByKey(String key) async {
    try {
      final settingValue = await _localDataSource.getSettingsByKey(key);
      return Result.success(settingValue?['setting_value'] as String?);
    } catch (e) {
      return Result.error(AppException(message: 'Error getting settings: $e'));
    }
  }

  Future<Result<void>> updateSettings(String key, String value) async {
    try {
      await _localDataSource.updateSettings(key, value);
      return const Result.success(null);
    } catch (e) {
      return Result.error(AppException(message: 'Error updating settings: $e'));
    }
  }
}
