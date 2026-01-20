import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/model/todo_model.dart';
import 'bloc/todo_bloc.dart';
import 'cubit/todo_cubit.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Todo")),
      body: BlocBuilder<TodoBloc, TodoState>(
        builder: (context, state) {
          if (state is TodoLoaded) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListView.separated(
                itemBuilder: (context, index) {
                  final todo = state.todoList[index];
                  return ListTile(
                    title: Text(todo.title),
                    subtitle: Text(todo.subTitle),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {
                            // context.read<TodoCubit>().delete(state[index]);
                            context.read<TodoBloc>().add(DeleteTodoEvent(index));
                          },
                          icon: Icon(Icons.delete),
                        ),
                        IconButton(
                          onPressed: () {
                            Random rand = Random();
                            int random = rand.nextInt(100);
                            final todo = TodoModel(title: "Title $random", subTitle: "subTitle ${random}");
                            // context.read<TodoBloc>().edit(index, todo);
                            context.read<TodoBloc>().add(EditTodoEvent(index, todo));
                          },
                          icon: Icon(Icons.edit),
                        ),
                      ],
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return SizedBox(height: 10);
                },
                itemCount: state.todoList.length,
              ),
            );
          }

          return SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Random rand = Random();
          int random = rand.nextInt(100);
          final todo = TodoModel(title: "Title $random", subTitle: "subTitle ${random}");
          // context.read<TodoCubit>().addTodo(TodoModel(title: "Title $random", subTitle: "subTitle ${random}"));

          context.read<TodoBloc>().add(AddTodoEvent(todo));
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
