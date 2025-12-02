import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:todo/src/core/managers/managers.dart';
import 'package:todo/src/core/utils/validators.dart';
import 'package:todo/src/domain/todo.dart';

class AddEditTodoBottomSheet extends StatefulWidget {
  const AddEditTodoBottomSheet({
    super.key,
    this.initialTodo,
    this.initialDateTime,
    required this.onSaveTodo,
  }) : assert(
         initialTodo != null || initialDateTime != null,
         'Both initialTodo and initialDateTime can not be null.',
       );

  final TodoEntity? initialTodo;
  final DateTime? initialDateTime;
  final ValueChanged<TodoEntity> onSaveTodo;

  static show({
    required BuildContext context,
    required ValueChanged<TodoEntity> onSaveTodo,
    DateTime? initialDateTime,
    TodoEntity? initialTodo,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder:
          (context) => AddEditTodoBottomSheet(
            onSaveTodo: onSaveTodo,
            initialDateTime: initialDateTime,
            initialTodo: initialTodo,
          ),
    );
  }

  @override
  State<AddEditTodoBottomSheet> createState() => _AddEditTodoBottomSheetState();
}

class _AddEditTodoBottomSheetState extends State<AddEditTodoBottomSheet> {
  late final TextEditingController _titleController;
  late final ValueNotifier<DateTime> _selectedDateTime;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    _titleController = TextEditingController(text: widget.initialTodo?.title);
    _selectedDateTime = ValueNotifier((widget.initialTodo?.dueDate ?? widget.initialDateTime)!);
  }

  @override
  void dispose() {
    super.dispose();

    _titleController.dispose();
    _selectedDateTime.dispose();
  }

  Future<void> _pickDateTime() async {
    final DateTime? date = await showDatePicker(
      context: context,
      initialDate: _selectedDateTime.value,
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );

    if (date == null) return;

    if (mounted) {
      final TimeOfDay? time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(_selectedDateTime.value),
      );

      if (time == null) return;
      _selectedDateTime.value = DateTime(date.year, date.month, date.day, time.hour, time.minute);
    }
  }

  void _savetodo() {
    if (_formKey.currentState?.validate() ?? false) {
      final newtodo = TodoEntity(
        id: widget.initialTodo?.id, // For editting todo
        title: _titleController.text.trim(),
        dueDate: _selectedDateTime.value,
      );
      widget.onSaveTodo(newtodo);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final viewInsets = MediaQuery.of(context).viewInsets;

    return Padding(
      padding: EdgeInsets.only(bottom: viewInsets.bottom),
      child: SafeArea(
        child: BottomSheet(
          enableDrag: false,
          backgroundColor: theme.bottomSheetTheme.backgroundColor,
          onClosing: () {},
          builder:
              (_) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 15,
                    children: [
                      _buildHeader(theme, context),
                      TextFormField(
                        controller: _titleController,
                        validator: Validators.validateFieldNotBeEmpty,
                        decoration: const InputDecoration(
                          hintText: AppStrings.type,
                          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildDateTimeSelector(theme),
                          Align(
                            alignment: Alignment.centerRight,
                            child: ElevatedButton(
                              onPressed: _savetodo,
                              style: ElevatedButton.styleFrom(
                                shape: const CircleBorder(),
                                padding: const EdgeInsets.all(10),
                                backgroundColor: theme.colorScheme.primary,
                                foregroundColor: theme.colorScheme.onPrimary,
                              ),
                              child: const Icon(Icons.check, size: 30),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
        ),
      ),
    );
  }

  Widget _buildDateTimeSelector(ThemeData theme) {
    return InkWell(
      onTap: _pickDateTime,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(Icons.calendar_today_outlined, color: theme.colorScheme.primary),
            const SizedBox(width: 12),
            ValueListenableBuilder(
              valueListenable: _selectedDateTime,
              builder:
                  (_, dateTime, _) => Text(
                    DateFormat('E, MMM d, yyyy \'at\' HH:mm').format(dateTime),
                    style: theme.textTheme.bodyLarge,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme, BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          AppStrings.addTask,
          style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeightManager.bold),
        ),
        IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close_rounded)),
      ],
    );
  }
}
