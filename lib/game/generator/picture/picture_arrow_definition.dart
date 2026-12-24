
import '../../arrow.dart';

class PictureArrowDefinition {
  const PictureArrowDefinition({
    required this.row,
    required this.column,
    required this.path,
  });

  final int row;
  final int column;
  final List<ArrowDirection> path;
}

/// Stella-kissan Level 10 -kentän nuolireitit.
///
/// Reitit eivät leikkaa toisiaan tai itseään.
/// Jokainen nuoli päättyy laudan reunaan ja osoittaa ulospäin.
const stellaPictureArrows = <PictureArrowDefinition>[
  // Korvat.
  PictureArrowDefinition(
    row: 2,
    column: 2,
    path: [
      ArrowDirection.up,
      ArrowDirection.up,
    ],
  ),
  PictureArrowDefinition(
    row: 2,
    column: 8,
    path: [
      ArrowDirection.up,
      ArrowDirection.up,
    ],
  ),

  // Pään yläreuna.
  PictureArrowDefinition(
    row: 3,
    column: 3,
    path: [
      ArrowDirection.left,
      ArrowDirection.left,
      ArrowDirection.left,
    ],
  ),
  PictureArrowDefinition(
    row: 3,
    column: 7,
    path: [
      ArrowDirection.right,
      ArrowDirection.right,
      ArrowDirection.right,
    ],
  ),

  // Kasvojen sivut.
  PictureArrowDefinition(
    row: 4,
    column: 2,
    path: [
      ArrowDirection.down,
      ArrowDirection.down,
      ArrowDirection.down,
      ArrowDirection.left,
      ArrowDirection.left,
    ],
  ),
  PictureArrowDefinition(
    row: 4,
    column: 8,
    path: [
      ArrowDirection.down,
      ArrowDirection.down,
      ArrowDirection.down,
      ArrowDirection.right,
      ArrowDirection.right,
    ],
  ),

  // Silmät.
  PictureArrowDefinition(
    row: 5,
    column: 4,
    path: [
      ArrowDirection.up,
      ArrowDirection.up,
      ArrowDirection.up,
      ArrowDirection.up,
      ArrowDirection.up,
    ],
  ),
  PictureArrowDefinition(
    row: 5,
    column: 6,
    path: [
      ArrowDirection.up,
      ArrowDirection.up,
      ArrowDirection.up,
      ArrowDirection.up,
      ArrowDirection.up,
    ],
  ),

  // Kuono.
  PictureArrowDefinition(
    row: 6,
    column: 5,
    path: [
      ArrowDirection.down,
      ArrowDirection.down,
      ArrowDirection.down,
      ArrowDirection.down,
    ],
  ),

  // Vartalo ja tassut.
  PictureArrowDefinition(
    row: 7,
    column: 3,
    path: [
      ArrowDirection.down,
      ArrowDirection.down,
      ArrowDirection.down,
      ArrowDirection.left,
      ArrowDirection.left,
      ArrowDirection.left,
    ],
  ),
  PictureArrowDefinition(
    row: 7,
    column: 7,
    path: [
      ArrowDirection.down,
      ArrowDirection.down,
      ArrowDirection.down,
      ArrowDirection.right,
      ArrowDirection.right,
      ArrowDirection.right,
    ],
  ),

  // Häntä.
  PictureArrowDefinition(
    row: 8,
    column: 8,
    path: [
      ArrowDirection.right,
      ArrowDirection.right,
    ],
  ),
];
