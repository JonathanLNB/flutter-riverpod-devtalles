import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/futures_providers.dart';

class FamilyFutureScreen extends ConsumerStatefulWidget {
  const FamilyFutureScreen({super.key});

  @override
  FamilyFutureScreenState createState() => FamilyFutureScreenState();
}

class FamilyFutureScreenState extends ConsumerState<FamilyFutureScreen> {
  int pokemonId = 1;

  @override
  Widget build(BuildContext context) {
    final pokemonName = ref.watch(pokemonNameProvider(pokemonId));
    return Scaffold(
        appBar: AppBar(
          title: const Text('Family Future Provider StateFul'),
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
                setState(() {
                  pokemonId++;
                });
              },
            ),
            const SizedBox(height: 10),
            Visibility(
                visible: pokemonId > 1,
                child: FloatingActionButton(
                  heroTag: 'previous_pokemon',
                  onPressed: () {
                    setState(() {
                      pokemonId--;
                    });
                  },
                  child: const Icon(Icons.exposure_minus_1_rounded),
                ))
          ],
        ));
  }
}
