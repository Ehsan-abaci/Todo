import 'package:flutter/material.dart';
import 'package:todo/src/core/managers/managers.dart';
import 'package:intl/intl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/src/core/utils/utils.dart';
import 'package:todo/src/ui/home/cubit/date_selector/date_selector_cubit.dart';

class DaySelector extends StatelessWidget {
  const DaySelector({super.key});

  // Start the calendar from "Today"
  static final DateTime _startDate = DateTime.now();

  String _formatDateInMMMdd(DateTime date) {
    final now = DateTime.now();
    final tomorrow = now.add(const Duration(days: 1));

    if (Utils.isSameDay(date, now)) {
      return AppStrings.today;
    } else if (Utils.isSameDay(date, tomorrow)) {
      return AppStrings.tomorrow;
    } else {
      return DateFormat('MMM dd').format(date);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BlocBuilder<DateCubit, DateTime>(
            builder: (context, date) {
              return Text(_formatDateInMMMdd(date), style: theme.textTheme.headlineLarge);
            },
          ),
          const SizedBox(height: 15),
          Container(
            height: 70,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: theme.cardColor,
            ),
            child: PageView.builder(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, pageIndex) => _sevenDayItems(pageIndex),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sevenDayItems(int pageIndex) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(7, (dayIndex) {
        // MATH: Calculate the actual date for this specific slot
        final int daysToAdd = (pageIndex * 7) + dayIndex;
        final DateTime date = _startDate.add(Duration(days: daysToAdd));

        return Expanded(
          child: BlocBuilder<DateCubit, DateTime>(
            buildWhen: (p, c) => Utils.isSameDay(c, date) || Utils.isSameDay(p, date),
            builder: (context, selectedDate) {
              return _DayItemContainer(date: date, selectedDate: selectedDate);
            },
          ),
        );
      }),
    );
  }
}

class _DayItemContainer extends StatelessWidget {
  const _DayItemContainer({required this.date, required this.selectedDate});

  final DateTime date;
  final DateTime selectedDate;

  /// Helper to get the single letter Day Name (Mon, Tue, Wed...)
  String _getDayLetter(DateTime date) => DateFormat('E').format(date);

  void _selectDate(BuildContext context, DateTime newDate) {
    context.read<DateCubit>().selectDate(newDate);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isSelected = Utils.isSameDay(date, selectedDate);
    final isToday = Utils.isSameDay(date, DateTime.now());

    // Colors based on selection
    final backgroundColor = isSelected ? theme.colorScheme.primary : Colors.transparent;
    final textColor = isSelected ? theme.colorScheme.onPrimary : theme.textTheme.bodyMedium?.color;
    final borderColor = isToday ? theme.colorScheme.secondary : Colors.transparent;

    return GestureDetector(
      onTap: () {
        if (isSelected) return;
        _selectDate(context, date);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 5,
          children: [
            Text(
              _getDayLetter(date),
              style: theme.textTheme.labelMedium?.copyWith(color: textColor),
            ),
            Text(
              date.day.toString(),
              style: theme.textTheme.labelLarge?.copyWith(color: textColor),
            ),
          ],
        ),
      ),
    );
  }
}
