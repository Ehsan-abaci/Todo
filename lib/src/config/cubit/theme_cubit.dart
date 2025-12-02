import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart' show ThemeMode;
import 'package:todo/src/core/constants.dart';
import 'package:todo/src/data/settings/settings_repository.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final SettingsRepository _settingsRepository;

  ThemeCubit(this._settingsRepository) : super(ThemeMode.light);

  Future<void> init() async {
    final result = await _settingsRepository.getSettingsByKey(Constants.themeModeKey);
    result.fold(
      (success) => switch (ThemeMode.values.byName(success ?? ThemeMode.light.name)) {
        ThemeMode.light => emit(ThemeMode.light),
        ThemeMode.dark => emit(ThemeMode.dark),
        _ => emit(ThemeMode.light),
      },
      (error) {},
    );
  }

  Future<void> toggleTheme() async {
    final newTheme = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    final result = await _settingsRepository.updateSettings(Constants.themeModeKey, newTheme.name);
    result.fold((_) => emit(newTheme), (error) {});
  }
}
