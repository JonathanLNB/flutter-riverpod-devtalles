import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_app/config/config.dart';

final pokemonNameProvider = FutureProvider<String>((ref) async {
  final pokemonId = ref.watch(pokemonIdNotifier);
  final pokemonName = await PokemonInformation.getPokemonName(pokemonId);
  return pokemonName;
});

class PokemonIdNotifier extends Notifier<int> {
  @override
  int build() => 1;

  void increaseId() => state++;
}

final pokemonIdNotifier =
    NotifierProvider<PokemonIdNotifier, int>(PokemonIdNotifier.new);

final pokemonProvider =
    FutureProvider.family<String, int>((ref, pokemonId) async {
  final pokemonName = await PokemonInformation.getPokemonName(pokemonId);
  return pokemonName;
});
