import 'package:flutter/material.dart';

class TodoTile extends StatelessWidget {
  final String title;
  final String time;
  final bool isCompleted;
  final ValueChanged<bool>? onToggleTodo;
  final VoidCallback? onDeleteTodoTap;
  final VoidCallback? onEditTodoTap;

  const TodoTile({
    super.key,
    required this.title,
    required this.time,
    this.isCompleted = false,
    this.onToggleTodo,
    this.onDeleteTodoTap,
    this.onEditTodoTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final titleStyle =
        isCompleted
            ? theme.textTheme.bodyMedium?.copyWith(
              decoration: TextDecoration.lineThrough,
              color: theme.disabledColor,
            )
            : theme.textTheme.bodyMedium;

    final timeStyle =
        isCompleted
            ? theme.textTheme.bodySmall?.copyWith(
              decoration: TextDecoration.lineThrough,
              color: theme.disabledColor,
            )
            : theme.textTheme.bodySmall;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: () => onToggleTodo?.call(!isCompleted),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: ColoredBox(
            color: theme.cardColor,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Checkbox(
                    value: isCompleted,
                    onChanged: (value) => onToggleTodo?.call(value ?? false),
                  ),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 5,
                      children: [Text(title, style: titleStyle), Text(time, style: timeStyle)],
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: onDeleteTodoTap,
                        icon: Icon(Icons.delete_rounded, color: theme.colorScheme.error),
                      ),
                      IconButton(
                        onPressed: onEditTodoTap,
                        icon: Icon(Icons.edit, color: theme.colorScheme.inverseSurface),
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
}
