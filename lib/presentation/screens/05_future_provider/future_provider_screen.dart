import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_app/presentation/providers/futures_providers.dart';

class FutureProviderScreen extends ConsumerWidget {
  const FutureProviderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pokemonId = ref.watch(pokemonIdProvider);
    final pokemonName = ref.watch(pokemonNameProvider(pokemonId));
    return Scaffold(
        appBar: AppBar(
          title: const Text('Future Provider'),
        ),
        body: Center(
          child: pokemonName.when(
              data: (data) => Text(data),
              error: (_, __) =>
                  const Text("No fue posible descargar la inforamción"),
              loading: () => const CircularProgressIndicator()),
        ),
        floatingActionButton: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            FloatingActionButton(
              heroTag: 'next_pokemon',
              child: const Icon(Icons.plus_one_rounded),
              onPressed: () {
                ref.read(pokemonIdProvider.notifier).nextPokemon();
              },
            ),
            const SizedBox(height: 10),
            Visibility(
                visible: pokemonId > 1,
                child: FloatingActionButton(
                  heroTag: 'previous_pokemon',
                  onPressed: () {
                    ref.read(pokemonIdProvider.notifier).previousPokemon();
                  },
                  child: const Icon(Icons.exposure_minus_1_rounded),
                ))
          ],
        ));
  }
}
