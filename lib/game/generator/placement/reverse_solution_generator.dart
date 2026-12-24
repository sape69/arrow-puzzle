
import 'dart:math';

import '../../arrow.dart';
import '../../level_data.dart';
import '../geometry/arrow_geometry.dart';
import '../rules/placement_rules.dart';
import 'reverse_arrow_factory.dart';
import 'reverse_solution_direction_builder.dart';
import 'reverse_solution_direction_plan.dart';
import 'reverse_solution_order.dart';
import 'reverse_solution_order_validator.dart';
import 'reverse_solution_path.dart';

class ReverseSolutionGenerator {
  const ReverseSolutionGenerator({
    ReverseSolutionDirectionBuilder directionBuilder =
        const ReverseSolutionDirectionBuilder(),
    ArrowGeometry geometry = const ArrowGeometry(),
    PlacementRules placementRules = const PlacementRules(),
    ReverseArrowFactory arrowFactory =
        const ReverseArrowFactory(),
    ReverseSolutionPath solutionPath =
        const ReverseSolutionPath(),
    ReverseSolutionOrderValidator orderValidator =
        const ReverseSolutionOrderValidator(),
  })  : _directionBuilder = directionBuilder,
        _geometry = geometry,
        _placementRules = placementRules,
        _arrowFactory = arrowFactory,
        _solutionPath = solutionPath,
        _orderValidator = orderValidator;

  final ReverseSolutionDirectionBuilder _directionBuilder;
  final ArrowGeometry _geometry;
  final PlacementRules _placementRules;
  final ReverseArrowFactory _arrowFactory;
  final ReverseSolutionPath _solutionPath;
  final ReverseSolutionOrderValidator _orderValidator;

  LevelData generate({
    required int size,
    required int arrowCount,
    required Random random,
    int maxAttemptsPerArrow = 100,
    int maxLength = 3,
  }) {
    if (size < 1) {
      throw ArgumentError(
        'Board size must be positive.',
      );
    }

    if (arrowCount < 1) {
      throw ArgumentError(
        'Arrow count must be positive.',
      );
    }

    if (maxAttemptsPerArrow < 1) {
      throw ArgumentError(
        'Maximum attempts per arrow must be positive.',
      );
    }

    if (maxLength < 1) {
      throw ArgumentError(
        'Maximum arrow length must be positive.',
      );
    }

    for (var restart = 0; restart < 20; restart++) {
      final directionPlan = _directionBuilder.build(
        arrowCount: arrowCount,
        random: random,
      );

      final arrows = _buildReverseSolution(
        size: size,
        directionPlan: directionPlan,
        random: random,
        maxAttemptsPerArrow: maxAttemptsPerArrow,
        maxLength: maxLength,
      );

      if (arrows == null) {
        continue;
      }

      final order = ReverseSolutionOrder(
        arrows: arrows,
      );

      if (!_orderValidator.isValid(
        arrows: arrows,
        order: order,
        boardSize: size,
      )) {
        continue;
      }

      return LevelData(
        size: size,
        arrows: arrows,
      );
    }

    throw StateError(
      'Could not generate a reverse-first level '
      'with $arrowCount arrows on a '
      '${size}x$size board.',
    );
  }

  List<Arrow>? _buildReverseSolution({
    required int size,
    required ReverseSolutionDirectionPlan directionPlan,
    required Random random,
    required int maxAttemptsPerArrow,
    required int maxLength,
  }) {
    final reverseArrows = <Arrow>[];

    // Rakennetaan ratkaisu lopusta alkuun.
    for (var index = directionPlan.length - 1;
        index >= 0;
        index--) {
      final direction = directionPlan[index];

      Arrow? placed;

      for (var attempt = 0;
          attempt < maxAttemptsPerArrow;
          attempt++) {
        final candidate = _arrowFactory.create(
          boardSize: size,
          random: random,
          exitDirection: direction,
          maxLength: maxLength,
        );

        if (!_geometry.isValidPath(
          candidate,
          size,
        )) {
          continue;
        }

        if (!_placementRules.canPlace(
          candidate,
          reverseArrows,
        )) {
          continue;
        }

        final simulated = <Arrow>[
          ...reverseArrows,
          candidate,
        ];

        // Uuden nuolen täytyy päästä poistumaan
        // ennen kaikkia myöhemmin poistuvia nuolia.
        if (!_solutionPath.canExit(
          arrow: candidate,
          arrows: simulated,
          boardSize: size,
        )) {
          continue;
        }

        placed = candidate;
        break;
      }

      if (placed == null) {
        return null;
      }

      reverseArrows.add(placed);
    }

    // Palautetaan nuolet varsinaiseen
    // poistumisjärjestykseen.
    return reverseArrows.reversed.toList();
  }
}
