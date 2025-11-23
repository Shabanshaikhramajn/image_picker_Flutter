import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_ipker/bloc/todo/todo_event.dart';
import 'package:image_ipker/bloc/todo/todo_state.dart';

class TodoBloc extends Bloc<ToDoEvent, ToDoState> {
  final List<String> todosList = [];
  TodoBloc() : super(const ToDoState()) {
    on<AddToDoEvent>(_addToDoEvent);
  }

  void _addToDoEvent(AddToDoEvent event, Emitter<ToDoState> emit) {
    todosList.add(event.task);

    emit(state.copyWith(todosList: List.from(todosList)));
  }
}
