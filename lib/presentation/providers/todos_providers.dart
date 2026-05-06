import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:riverpod_app/config/config.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/todo.dart';

part 'todos_providers.g.dart';

const uuid = Uuid();

enum FilterType { all, completed, pending }

@riverpod
class TodoCurrentFilter extends _$TodoCurrentFilter {
  @override
  FilterType build() => FilterType.all;

  void changeCurrentFilter(FilterType newFilter) {
    state = newFilter;
  }
}

@riverpod
class Todos extends _$Todos {
  @override
  List<Todo> build() => [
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
            completedAt: DateTime.now()),
        Todo(
            id: uuid.v4(),
            description: RandomGenerator.getRandomName(),
            completedAt: null),
        Todo(
            id: uuid.v4(),
            description: RandomGenerator.getRandomName(),
            completedAt: DateTime.now()),
      ];

  void completeTodo(String id) {
    state = state.map((todo) {
      if (todo.id == id) {
        return todo.copyWith(
            completedAt: todo.completedAt != null ? null : DateTime.now());
      }
      return todo;
    }).toList();
  }

  void createTodo() {
    state = [
      ...state,
      Todo(
          id: uuid.v4(),
          description: RandomGenerator.getRandomName(),
          completedAt: null)
    ];
  }
}

@riverpod
List<Todo> todosFiltered(Ref ref, FilterType filter) {
  final todoList = ref.watch(todosProvider);
  switch (filter) {
    case FilterType.all:
      return todoList;
    case FilterType.completed:
      return todoList.where((todo) => todo.done).toList();
    case FilterType.pending:
      return todoList.where((todo) => !todo.done).toList();
  }
}
