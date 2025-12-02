import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todo/src/core/constants.dart';
import 'package:todo/src/data/settings/settings_repository.dart';

part 'todo_filter_state.dart';

class TodoFilterCubit extends Cubit<TodoFilterState> {
  final SettingsRepository _settingsRepository;
  TodoFilterCubit(this._settingsRepository) : super(TodoFilterState.initial());

  Future<void> init() async {
    final result = await _settingsRepository.getSettingsByKey(Constants.isHideCompletedKey);
    result.fold(
      (success) => emit(state.copyWith(isHideCompleted: success == 'true' ? true : false)),
      (error) => emit(state.copyWith(isHideCompleted: false)),
    );
  }

  Future<void> toggleFilter() async {
    final newIsHideCompleted = !state.isHideCompleted;
    await _settingsRepository.updateSettings(Constants.isHideCompletedKey, newIsHideCompleted.toString());
    emit(state.copyWith(isHideCompleted: newIsHideCompleted));
  }
}
