
import 'package:flutter_test/flutter_test.dart';

import 'package:arrow_puzzle/game/game_board.dart';
import 'package:arrow_puzzle/game/generator/picture/picture_definition.dart';
import 'package:arrow_puzzle/game/generator/picture/picture_generator.dart';

void main() {
  test('Stella picture should generate arrows on a 61x61 board', () {
    const generator = PictureGenerator();

    final level = generator.generate(stellaCatPicture);

    expect(stellaCatPicture.height, 61);
    expect(stellaCatPicture.width, 61);

    for (final row in stellaCatPicture.pattern) {
      expect(row.length, 61);
    }

    expect(level.size, 61);
    expect(level.arrows, isNotEmpty);

    for (final arrow in level.arrows) {
      expect(arrow.length, greaterThan(0));
    }
  });

  test('All Stella arrows can eventually be removed', () {
    const generator = PictureGenerator();

    final level = generator.generate(stellaCatPicture);
    final board = GameBoard(level: level);

    final initialArrowCount = board.arrows.length;
    var removedArrows = 0;

    while (board.arrows.isNotEmpty) {
      final removable = board.arrows
          .where((arrow) => board.canExit(arrow))
          .toList();

      expect(
        removable,
        isNotEmpty,
        reason: 'Stella level is stuck: no arrow can exit.',
      );

      board.removeArrow(removable.first);
      removedArrows++;
    }

    expect(removedArrows, initialArrowCount);
    expect(board.arrows, isEmpty);
  });
}
