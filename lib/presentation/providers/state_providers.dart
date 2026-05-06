import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:riverpod_app/config/config.dart';

part 'state_providers.g.dart';

class PrimitiveData {
  int counter;
  String name;

  PrimitiveData({required this.counter, required this.name});

  PrimitiveData copyWith({int? counter, String? name}) =>
      PrimitiveData(counter: counter ?? this.counter, name: name ?? this.name);
}

@riverpod
class PrimitiveNotifier extends _$PrimitiveNotifier {
  @override
  PrimitiveData build() =>
      PrimitiveData(counter: 5, name: "Jonathan Bustamante");

  void increment() {
    state = state.copyWith(counter: state.counter + 1);
  }

  void changeName() {
    state = state.copyWith(name: RandomGenerator.getRandomName());
  }
}

@Riverpod(keepAlive: true)
class ThemeNotifier extends _$ThemeNotifier {
  @override
  bool build() => false;

  void toggled() {
    state = !state;
  }
}
