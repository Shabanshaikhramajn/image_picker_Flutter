import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_ipker/bloc/todo/todo_bloc.dart';
import 'package:image_ipker/bloc/todo/todo_event.dart';
import 'package:image_ipker/bloc/todo/todo_state.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todo App')),
      body: BlocBuilder<TodoBloc, ToDoState>(
        builder: (context, state) {
          if (state.todosList.isEmpty) {
            return Text('No todos found');
          } else if (state.todosList.isNotEmpty) {
            return ListView.builder(
              itemCount: state.todosList.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(state.todosList[index]),
                  trailing: IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.delete),
                  ),
                );
              },
            );
          } else {
            return SizedBox();
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          for (int i = 0; i < 5; i++){
           context.read<TodoBloc>().add(AddToDoEvent(task: 'Task : ${i.toString()}'));

          }
          
        },
      ),
    );
  }
}
