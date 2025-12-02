import 'package:bloc/bloc.dart';

class DateCubit extends Cubit<DateTime> {
  DateCubit() : super(_normalizeDate(DateTime.now()));

  static DateTime _normalizeDate(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  void selectDate(DateTime newDate) {
    emit(_normalizeDate(newDate));
  }
}
