import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../config/helpers/random_generator.dart';

class StateProviderScreen {
  final int counter;
  final String name;

  const StateProviderScreen({required this.counter, required this.name});

  StateProviderScreen copyWith({int? counter, String? name}) =>
      StateProviderScreen(
          counter: counter ?? this.counter, name: name ?? this.name);
}

class StateProviderScreenNotifier extends Notifier<StateProviderScreen> {
  @override
  StateProviderScreen build() =>
      const StateProviderScreen(counter: 5, name: "Jonathan Bustamante");

  void increment() => state = state.copyWith(counter: state.counter + 1);

  void randomName() =>
      state = state.copyWith(name: RandomGenerator.getRandomName());
}

class ThemeNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void toggle() => state = !state;
}

final stateProviderScreen = NotifierProvider.autoDispose<
    StateProviderScreenNotifier,
    StateProviderScreen>(StateProviderScreenNotifier.new);

final themeProvider = NotifierProvider<ThemeNotifier, bool>(ThemeNotifier.new);
