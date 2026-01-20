part of 'todo_bloc.dart';

@immutable
sealed class TodoEvent {}

class AddTodoEvent extends TodoEvent {
  final TodoModel todo;

  AddTodoEvent(this.todo);
}

class DeleteTodoEvent extends TodoEvent {
  final int index;

  DeleteTodoEvent(this.index);
}

class EditTodoEvent extends TodoEvent {
  final int index;
  final TodoModel todo;

  EditTodoEvent(this.index, this.todo);
}
