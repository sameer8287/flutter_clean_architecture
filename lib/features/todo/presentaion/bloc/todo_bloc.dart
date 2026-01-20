import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../data/model/todo_model.dart';

part 'todo_event.dart';

part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TodoBloc() : super(TodoInitial()) {
    on<AddTodoEvent>(_onAddEvent);
    on<EditTodoEvent>(_onEditEvent);
    on<DeleteTodoEvent>(_onDeleteEvent);
  }

  void _onAddEvent(AddTodoEvent event, Emitter<TodoState> emit) {
    final currentTodoList = state is TodoLoaded ? (state as TodoLoaded).todoList : [];
    emit(TodoLoaded([...currentTodoList, event.todo]));
  }

  void _onEditEvent(EditTodoEvent event, Emitter<TodoState> emit) {
    final currentTodoList = state is TodoLoaded ? (state as TodoLoaded).todoList : [];

    currentTodoList[event.index] = event.todo;

    emit(TodoLoaded([...currentTodoList]));

  }

  void _onDeleteEvent(DeleteTodoEvent event, Emitter<TodoState> emit) {
    final currentTodoList = state is TodoLoaded ? (state as TodoLoaded).todoList : [];

    final updatedTodoList = currentTodoList..removeAt(event.index);

    emit(TodoLoaded([...updatedTodoList]));

  }

  @override
  void onChange(Change<TodoState> change) {
    // TODO: implement onChange
    super.onChange(change);
  }

  @override
  void onError(Object error, StackTrace stackTrace) {
    // TODO: implement onError
    super.onError(error, stackTrace);
  }
  @override
  void onDone(TodoEvent event, [Object? error, StackTrace? stackTrace]) {
    // TODO: implement onDone
    super.onDone(event, error, stackTrace);
  }

  @override
  void onTransition(Transition<TodoEvent, TodoState> transition) {
    // TODO: implement onTransition
    super.onTransition(transition);
  }
}
