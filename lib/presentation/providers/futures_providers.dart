import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:riverpod_app/config/config.dart';

part 'futures_providers.g.dart';

@Riverpod(keepAlive: true)
Future<String> pokemonName(Ref ref, int pokemonId) async {
  final pokemonName = await PokemonInformation.getPokemonName(pokemonId);

  ref.onDispose(() {
    print("Estamos a punto de eliminar este provider");
  });

  return pokemonName;
}

@riverpod
class PokemonId extends _$PokemonId {
  @override
  int build() => 1;

  void nextPokemon() {
    state++;
  }

  void previousPokemon() {
    if (state > 1) state--;
  }
}
