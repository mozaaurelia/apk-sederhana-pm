import 'package:flutter/material.dart';
import 'package:provider/provider.dart';  
import 'provider.dart';


class TodoItem extends StatelessWidget {
  final int index;
  const TodoItem({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final todoProvider = Provider.of<TodoProvider>(context); 
    final todo = todoProvider.todos[index];

    return ListTile(
      leading: Checkbox(
        value: todo.isDone,
        onChanged: (_) => todoProvider.toggleTodo(index),
      ),
      title: Text(
        todo.title,
        style: TextStyle(
          decoration: todo.isDone ? TextDecoration.lineThrough : null,
        ),
      ),
      trailing: IconButton(
        icon: const Icon(Icons.delete, color: Colors.red),
        onPressed: () => todoProvider.removeTodo(index),
      ),
    );
  }
}
