
import 'package:flutter_test/flutter_test.dart';

import 'package:arrow_puzzle/game/arrow.dart';
import 'package:arrow_puzzle/game/generator/picture/picture_definition.dart';
import 'package:arrow_puzzle/game/generator/picture/picture_generator.dart';

void main() {
  test(
    'Stella picture should generate arrows on a 25x25 board',
    () {
      const generator = PictureGenerator();

      final level = generator.generate(
        stellaCatPicture,
      );

      expect(level.size, 25);
      expect(level.arrows, isNotEmpty);
      expect(level.arrows.length, 48);

      for (final arrow in level.arrows) {
        expect(arrow.length, greaterThan(0));
        expect(
          ArrowDirection.values,
          contains(arrow.direction),
        );
      }
    },
  );
}
