import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_app/config/config.dart';
import 'package:riverpod_app/domain/domain.dart';
import 'package:uuid/uuid.dart';

const uuid = Uuid();

enum TodoFilter { all, completed, pending }

class TodoState {
  final TodoFilter filter;
  final List<Todo> todoList;

  const TodoState({required this.filter, required this.todoList});

  TodoState copyWith({TodoFilter? filter, List<Todo>? todoList}) => TodoState(
      filter: filter ?? this.filter, todoList: todoList ?? this.todoList);

  List<Todo> filteredTodos() {
    switch (filter) {
      case TodoFilter.all:
        return todoList;
      case TodoFilter.completed:
        return todoList.where((e) => e.done).toList();
      case TodoFilter.pending:
        return todoList.where((e) => !e.done).toList();
    }
  }
}

class TodoNotifier extends Notifier<TodoState> {
  @override
  TodoState build() => TodoState(filter: TodoFilter.all, todoList: [
        Todo(
            id: uuid.v4(),
            description: RandomGenerator.getRandomName(),
            completedAt: null),
        Todo(
            id: uuid.v4(),
            description: RandomGenerator.getRandomName(),
            completedAt: null),
        Todo(
            id: uuid.v4(),
            description: RandomGenerator.getRandomName(),
            completedAt: DateTime.now()),
        Todo(
            id: uuid.v4(),
            description: RandomGenerator.getRandomName(),
            completedAt: null),
        Todo(
            id: uuid.v4(),
            description: RandomGenerator.getRandomName(),
            completedAt: DateTime.now()),
        Todo(
            id: uuid.v4(),
            description: RandomGenerator.getRandomName(),
            completedAt: DateTime.now()),
      ]);

  void setFilter(TodoFilter selectedOption) {
    state = state.copyWith(filter: selectedOption);
  }

  void addNewTask() {
    state = state.copyWith(todoList: [
      ...state.todoList,
      Todo(
          id: uuid.v4(),
          description: RandomGenerator.getRandomName(),
          completedAt: null),
    ]);
  }

  void completedTask(String id) {
    final newList = state.todoList.map((todo) {
      if (todo.id != id) return todo;
      return todo.copyWith(
        completedAt: todo.completedAt != null ? null : DateTime.now(),
      );
    }).toList();
    state = state.copyWith(todoList: newList);
  }
}

final todoProvider =
    NotifierProvider<TodoNotifier, TodoState>(TodoNotifier.new);
