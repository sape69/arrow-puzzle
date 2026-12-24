
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../game/arrow.dart';
import '../game/game_board.dart';
import 'arrow_exit_animation.dart';
import 'arrow_widget.dart';

class GameBoardWidget extends StatelessWidget {
  const GameBoardWidget({
    super.key,
    required this.board,
    required this.onArrowTap,
    required this.exitingArrow,
    required this.failedArrow,
    required this.onExitFinished,
  });

  final GameBoard board;
  final ValueChanged<Arrow> onArrowTap;
  final Arrow? exitingArrow;
  final Arrow? failedArrow;
  final ValueChanged<Arrow> onExitFinished;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final viewportSize = math.min(
            constraints.maxWidth,
            constraints.maxHeight,
          );

          // Suurella ruudukolla jokaiselle ruudulle
          // varataan riittävästi tilaa zoomausta varten.
          final spacing = _spacing;
          final padding = _padding;

          final requiredSize =
              (board.size * 16.0) +
              (board.size - 1) * spacing +
              padding * 2;

          final boardDimension = math.max(
            viewportSize,
            requiredSize,
          );

          return ClipRect(
            child: InteractiveViewer(
              constrained: false,
              alignment: Alignment.center,
              minScale: 0.5,
              maxScale: 5.0,
              boundaryMargin: EdgeInsets.all(
                boardDimension * 0.15,
              ),
              child: SizedBox(
                width: boardDimension,
                height: boardDimension,
                child: _buildBoard(boardDimension),
              ),
            ),
          );
        },
      ),
    );
  }

  double get _spacing {
    if (board.size >= 40) return 1.0;
    if (board.size >= 20) return 2.0;
    return 4.0;
  }

  double get _padding {
    if (board.size >= 40) return 8.0;
    if (board.size >= 20) return 12.0;
    return 16.0;
  }

  Widget _buildBoard(double boardWidth) {
    final spacing = _spacing;
    final padding = _padding;

    final availableWidth =
        boardWidth -
        padding * 2 -
        spacing * (board.size - 1);

    final cellSize = availableWidth / board.size;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Padding(
          padding: EdgeInsets.all(padding),
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate:
                SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: board.size,
              crossAxisSpacing: spacing,
              mainAxisSpacing: spacing,
            ),
            itemCount: board.size * board.size,
            itemBuilder: (context, index) {
              return Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF21113B),
                  borderRadius: BorderRadius.circular(
                    board.size >= 40 ? 2 : 8,
                  ),
                ),
              );
            },
          ),
        ),
        ..._buildArrowWidgets(
          cellSize,
          spacing,
          padding,
        ),
        if (exitingArrow != null)
          _buildExitAnimation(
            exitingArrow!,
            cellSize,
            spacing,
            padding,
          ),
      ],
    );
  }

  List<Widget> _buildArrowWidgets(
    double cellSize,
    double spacing,
    double padding,
  ) {
    final widgets = <Widget>[];

    for (final arrow in board.arrows) {
      if (arrow == exitingArrow) continue;

      widgets.add(
        _buildArrow(
          arrow,
          cellSize,
          spacing,
          padding,
        ),
      );
    }

    return widgets;
  }

  Widget _buildArrow(
    Arrow arrow,
    double cellSize,
    double spacing,
    double padding,
  ) {
    final isFailed = failedArrow == arrow;

    final arrowWidget = isFailed
        ? _buildFailedArrow(arrow, cellSize)
        : _buildNormalArrow(arrow, cellSize);

    return Positioned(
      left: _arrowLeft(arrow, cellSize, spacing, padding),
      top: _arrowTop(arrow, cellSize, spacing, padding),
      width: _arrowWidth(arrow, cellSize, spacing),
      height: _arrowHeight(arrow, cellSize, spacing),
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: isFailed ? null : () => onArrowTap(arrow),
        child: arrowWidget,
      ),
    );
  }

  Widget _buildExitAnimation(
    Arrow arrow,
    double cellSize,
    double spacing,
    double padding,
  ) {
    final startX =
        padding + arrow.column * (cellSize + spacing);
    final startY =
        padding + arrow.row * (cellSize + spacing);

    return Positioned.fill(
      child: IgnorePointer(
        child: Transform.translate(
          offset: Offset(startX, startY),
          child: TweenAnimationBuilder<double>(
            key: ValueKey('exit-${arrow.hashCode}'),
            tween: Tween(begin: 0, end: 1),
            duration: const Duration(milliseconds: 700),
            curve: Curves.easeInOut,
            onEnd: () => onExitFinished(arrow),
            builder: (context, value, child) {
              return ArrowExitAnimation(
                arrow: arrow,
                progress: value,
                cellSize: cellSize,
                spacing: spacing,
                boardSize: board.size,
                color: Colors.green,
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildNormalArrow(Arrow arrow, double cellSize) {
    return Center(
      child: ArrowWidget(
        arrow: arrow,
        cellSize: cellSize,
        spacing: _spacing,
      ),
    );
  }

  Widget _buildFailedArrow(Arrow arrow, double cellSize) {
    return TweenAnimationBuilder<double>(
      key: ValueKey('failed-$arrow'),
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 650),
      curve: Curves.easeInOut,
      builder: (context, value, child) {
        return Transform.translate(
          offset: _collisionOffset(arrow, value, cellSize),
          child: child,
        );
      },
      child: Center(
        child: ArrowWidget(
          arrow: arrow,
          cellSize: cellSize,
          spacing: _spacing,
          color: Colors.red,
        ),
      ),
    );
  }

  double _arrowWidth(
    Arrow arrow,
    double cellSize,
    double spacing,
  ) {
    if (arrow.isBent) {
      return _bentWidth(arrow, cellSize, spacing);
    }

    if (arrow.direction == ArrowDirection.left ||
        arrow.direction == ArrowDirection.right) {
      return _arrowLength(arrow, cellSize, spacing);
    }

    return cellSize;
  }

  double _arrowHeight(
    Arrow arrow,
    double cellSize,
    double spacing,
  ) {
    if (arrow.isBent) {
      return _bentHeight(arrow, cellSize, spacing);
    }

    if (arrow.direction == ArrowDirection.up ||
        arrow.direction == ArrowDirection.down) {
      return _arrowLength(arrow, cellSize, spacing);
    }

    return cellSize;
  }

  double _arrowLength(
    Arrow arrow,
    double cellSize,
    double spacing,
  ) {
    return arrow.length * cellSize +
        (arrow.length - 1) * spacing;
  }

  double _bentWidth(
    Arrow arrow,
    double cellSize,
    double spacing,
  ) {
    var column = 0;
    var minColumn = 0;
    var maxColumn = 0;

    for (final direction in arrow.path) {
      if (direction == ArrowDirection.left) column--;
      if (direction == ArrowDirection.right) column++;

      minColumn = math.min(minColumn, column);
      maxColumn = math.max(maxColumn, column);
    }

    return (maxColumn - minColumn + 1) * cellSize +
        (maxColumn - minColumn) * spacing;
  }

  double _bentHeight(
    Arrow arrow,
    double cellSize,
    double spacing,
  ) {
    var row = 0;
    var minRow = 0;
    var maxRow = 0;

    for (final direction in arrow.path) {
      if (direction == ArrowDirection.up) row--;
      if (direction == ArrowDirection.down) row++;

      minRow = math.min(minRow, row);
      maxRow = math.max(maxRow, row);
    }

    return (maxRow - minRow + 1) * cellSize +
        (maxRow - minRow) * spacing;
  }

  double _arrowLeft(
    Arrow arrow,
    double cellSize,
    double spacing,
    double padding,
  ) {
    if (arrow.isBent) {
      return _bentLeft(arrow, cellSize, spacing, padding);
    }

    if (arrow.direction == ArrowDirection.left) {
      return padding +
          (arrow.column - arrow.length + 1) *
              (cellSize + spacing);
    }

    return padding + arrow.column * (cellSize + spacing);
  }

  double _arrowTop(
    Arrow arrow,
    double cellSize,
    double spacing,
    double padding,
  ) {
    if (arrow.isBent) {
      return _bentTop(arrow, cellSize, spacing, padding);
    }

    if (arrow.direction == ArrowDirection.up) {
      return padding +
          (arrow.row - arrow.length + 1) *
              (cellSize + spacing);
    }

    return padding + arrow.row * (cellSize + spacing);
  }

  double _bentLeft(
    Arrow arrow,
    double cellSize,
    double spacing,
    double padding,
  ) {
    var column = 0;
    var minColumn = 0;

    for (final direction in arrow.path) {
      if (direction == ArrowDirection.left) column--;
      if (direction == ArrowDirection.right) column++;
      minColumn = math.min(minColumn, column);
    }

    return padding +
        (arrow.column + minColumn) * (cellSize + spacing);
  }

  double _bentTop(
    Arrow arrow,
    double cellSize,
    double spacing,
    double padding,
  ) {
    var row = 0;
    var minRow = 0;

    for (final direction in arrow.path) {
      if (direction == ArrowDirection.up) row--;
      if (direction == ArrowDirection.down) row++;
      minRow = math.min(minRow, row);
    }

    return padding +
        (arrow.row + minRow) * (cellSize + spacing);
  }

  Offset _collisionOffset(
    Arrow arrow,
    double value,
    double cellSize,
  ) {
    final collisionDistance = math.min(24.0, cellSize * 0.45);

    final movement = value <= 0.5
        ? value * 2 * collisionDistance
        : (1 - value) * 2 * collisionDistance;

    switch (arrow.direction) {
      case ArrowDirection.up:
        return Offset(0, -movement);
      case ArrowDirection.right:
        return Offset(movement, 0);
      case ArrowDirection.down:
        return Offset(0, movement);
      case ArrowDirection.left:
        return Offset(-movement, 0);
    }
  }
}
