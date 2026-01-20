// import 'package:bloc/bloc.dart';
// import 'package:meta/meta.dart';

// part 'todo_state.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/core/utiles/app_logger.dart';

import '../../data/model/todo_model.dart';

class TodoCubit extends Cubit<List<TodoModel>> {
  TodoCubit() : super([]);

  void addTodo(TodoModel todo) {
    emit([...state, todo]);
  }

  void delete(TodoModel todo) {
    // state.where((element) => element == todo).toList();
    emit(state.where((element) => element != todo).toList());
  }

  void edit(int index, TodoModel todo) {
    final newState = [...state];
    newState[index] = todo;
    emit(newState);
  }

  @override
  void onChange(Change<List<TodoModel>> change) {
    super.onChange(change);
    AppLogger.i(change.toString());
  }

  @override
  void addError(Object error, [StackTrace? stackTrace]) {
    super.addError(error, stackTrace);
    AppLogger.e(error.toString());
  }
}
