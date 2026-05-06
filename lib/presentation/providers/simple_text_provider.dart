import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:riverpod_app/config/config.dart';

part 'simple_text_provider.g.dart';

@riverpod
String randomName(Ref ref) {
  return RandomGenerator.getRandomName();
}
