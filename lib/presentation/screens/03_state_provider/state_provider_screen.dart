import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_app/presentation/providers/providers.dart';
import 'package:riverpod_app/presentation/providers/state_providers.dart';

class StateProviderScreen extends ConsumerWidget {
  const StateProviderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counter = ref.watch(stateProviderScreen.select((s) => s.counter));
    final name = ref.watch(stateProviderScreen.select((s) => s.name));
    final isLightMode = ref.watch(themeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('State Provider'),
      ),
      body: Center(
        child: Column(
          children: [
            const Spacer(flex: 1),
            IconButton(
              icon: Icon(
                  isLightMode
                      ? Icons.light_mode_outlined
                      : Icons.dark_mode_outlined,
                  size: 100),
              onPressed: () {
                ref.read(themeProvider.notifier).toggle();
              },
            ),
            Text(name,
                style: const TextStyle(fontSize: 25)),
            TextButton.icon(
              icon: const Icon(Icons.add, size: 50),
              label: Text('$counter',
                  style: const TextStyle(fontSize: 100)),
              onPressed: () =>
                  ref.read(stateProviderScreen.notifier).increment(),
            ),
            const Spacer(flex: 2),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        label: const Text('Nombre aleatorio'),
        icon: const Icon(Icons.refresh_rounded),
        onPressed: () {
          ref.read(stateProviderScreen.notifier).randomName();
        },
      ),
    );
  }
}
