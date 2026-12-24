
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

/// Stella-kissan Level 10 -kenttä.
///
/// 23 nuolta muodostavat kissan kasvojen ja korvien
/// ääriviivoja, silmiä, kuonoa, viiksiä ja vartaloa.
///
/// Kaikki reitit pysyvät 11 x 11 -laudan sisällä.
/// Reitit eivät kulje toistensa tai itsensä päältä.
/// Jokainen nuoli päättyy reunaan ja osoittaa ulospäin.
const stellaPictureArrows = <PictureArrowDefinition>[
  // Vasemman korvan ääriviiva.
  PictureArrowDefinition(
    row: 3,
    column: 2,
    path: [
      ArrowDirection.up,
      ArrowDirection.up,
      ArrowDirection.left,
      ArrowDirection.left,
    ],
  ),

  // Oikean korvan ääriviiva.
  PictureArrowDefinition(
    row: 3,
    column: 8,
    path: [
      ArrowDirection.up,
      ArrowDirection.up,
      ArrowDirection.right,
      ArrowDirection.right,
    ],
  ),

  // Pään yläosa.
  PictureArrowDefinition(
    row: 2,
    column: 5,
    path: [
      ArrowDirection.up,
      ArrowDirection.up,
    ],
  ),

  // Pään vasen ja oikea reuna.
  PictureArrowDefinition(
    row: 4,
    column: 1,
    path: [
      ArrowDirection.left,
    ],
  ),
  PictureArrowDefinition(
    row: 4,
    column: 9,
    path: [
      ArrowDirection.right,
    ],
  ),

  // Leuan ja vartalon alaosa.
  PictureArrowDefinition(
    row: 7,
    column: 3,
    path: [
      ArrowDirection.down,
      ArrowDirection.down,
      ArrowDirection.down,
    ],
  ),
  PictureArrowDefinition(
    row: 7,
    column: 7,
    path: [
      ArrowDirection.down,
      ArrowDirection.down,
      ArrowDirection.down,
    ],
  ),

  // Silmät.
  PictureArrowDefinition(
    row: 4,
    column: 4,
    path: [
      ArrowDirection.up,
      ArrowDirection.up,
      ArrowDirection.up,
      ArrowDirection.up,
    ],
  ),
  PictureArrowDefinition(
    row: 4,
    column: 6,
    path: [
      ArrowDirection.up,
      ArrowDirection.up,
      ArrowDirection.up,
      ArrowDirection.up,
    ],
  ),

  // Ylemmät viikset.
  PictureArrowDefinition(
    row: 7,
    column: 2,
    path: [
      ArrowDirection.left,
      ArrowDirection.left,
    ],
  ),
  PictureArrowDefinition(
    row: 7,
    column: 8,
    path: [
      ArrowDirection.right,
      ArrowDirection.right,
    ],
  ),

  // Kuono.
  PictureArrowDefinition(
    row: 5,
    column: 5,
    path: [
      ArrowDirection.down,
      ArrowDirection.down,
      ArrowDirection.down,
      ArrowDirection.down,
      ArrowDirection.down,
    ],
  ),

  // Posket.
  PictureArrowDefinition(
    row: 5,
    column: 2,
    path: [
      ArrowDirection.left,
      ArrowDirection.left,
    ],
  ),
  PictureArrowDefinition(
    row: 5,
    column: 8,
    path: [
      ArrowDirection.right,
      ArrowDirection.right,
    ],
  ),

  // Vartalon sivut.
  PictureArrowDefinition(
    row: 8,
    column: 1,
    path: [
      ArrowDirection.down,
      ArrowDirection.down,
    ],
  ),
  PictureArrowDefinition(
    row: 8,
    column: 8,
    path: [
      ArrowDirection.down,
      ArrowDirection.down,
    ],
  ),

  // Häntä.
  PictureArrowDefinition(
    row: 9,
    column: 9,
    path: [
      ArrowDirection.right,
    ],
  ),

  // Korvien sisäosat.
  PictureArrowDefinition(
    row: 2,
    column: 3,
    path: [
      ArrowDirection.up,
      ArrowDirection.up,
    ],
  ),
  PictureArrowDefinition(
    row: 2,
    column: 7,
    path: [
      ArrowDirection.up,
      ArrowDirection.up,
    ],
  ),

  // Pään sivujen yksityiskohdat.
  PictureArrowDefinition(
    row: 3,
    column: 1,
    path: [
      ArrowDirection.left,
    ],
  ),
  PictureArrowDefinition(
    row: 3,
    column: 9,
    path: [
      ArrowDirection.right,
    ],
  ),

  // Alemmat viikset.
  PictureArrowDefinition(
    row: 6,
    column: 2,
    path: [
      ArrowDirection.left,
      ArrowDirection.left,
    ],
  ),
  PictureArrowDefinition(
    row: 6,
    column: 8,
    path: [
      ArrowDirection.right,
      ArrowDirection.right,
    ],
  ),
];
