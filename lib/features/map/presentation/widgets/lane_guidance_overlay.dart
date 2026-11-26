import 'package:flutter/material.dart';
import '../../../core/services/lane_service.dart';

class LaneGuidanceOverlay extends StatelessWidget {
  final List<LaneCase> laneCases;
  final Position? currentLocation;

  const LaneGuidanceOverlay({
    super.key,
    required this.laneCases,
    this.currentLocation,
  });

  @override
  Widget build(BuildContext context) {
    if (laneCases.isEmpty) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final bestCase = laneCases.first;

    return Material(
      elevation: 8,
      shadowColor: Colors.black.withOpacity(0.2),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: theme.colorScheme.outline.withOpacity(0.2),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Icon(
                  Icons.alt_route,
                  size: 20,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  'Lane Guidance',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const Spacer(),
                Text(
                  bestCase.source.toUpperCase(),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Road name
            Text(
              bestCase.road,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
                color: theme.colorScheme.onSurface.withOpacity(0.8),
              ),
            ),

            const SizedBox(height: 12),

            // Lane visualization
            _buildLaneVisualization(bestCase, theme),

            // Additional cases
            if (laneCases.length > 1) ...[
              const SizedBox(height: 12),
              Divider(
                color: theme.colorScheme.outline.withOpacity(0.2),
                height: 1,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: laneCases.skip(1).take(2).map((case_) {
                  return _buildMiniLaneCase(case_, theme);
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildLaneVisualization(LaneCase laneCase, ThemeData theme) {
    final lanes = laneCase.lanes;

    return Column(
      children: lanes.asMap().entries.map((entry) {
        final laneIndex = entry.key;
        final lane = entry.value;
        final isLast = laneIndex == lanes.length - 1;

        return Padding(
          padding: EdgeInsets.only(bottom: isLast ? 0 : 8),
          child: Row(
            children: lane.asMap().entries.map((laneEntry) {
              final directionIndex = laneEntry.key;
              final direction = laneEntry.value;
              final isLastDirection = directionIndex == lane.length - 1;

              return Row(
                children: [
                  _LaneDirectionIcon(
                    direction: direction,
                    color: theme.colorScheme.onSurface,
                    size: 28,
                  ),
                  if (!isLastDirection)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Icon(
                        Icons.arrow_forward,
                        size: 16,
                        color: theme.colorScheme.onSurface.withOpacity(0.4),
                      ),
                    ),
                ],
              );
            }).toList(),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildMiniLaneCase(LaneCase laneCase, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.colorScheme.outline.withOpacity(0.2),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            laneCase.road,
            style: theme.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 8),
          ...laneCase.lanes.first.take(3).map((direction) {
            return Padding(
              padding: const EdgeInsets.only(left: 4),
              child: _LaneDirectionIcon(
                direction: direction,
                color: theme.colorScheme.onSurface.withOpacity(0.7),
                size: 18,
              ),
            );
          }),
          if (laneCase.lanes.first.length > 3)
            Padding(
              padding: const EdgeInsets.only(left: 4),
              child: Text(
                '+${laneCase.lanes.first.length - 3}',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.5),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _LaneDirectionIcon extends StatelessWidget {
  final String direction;
  final Color color;
  final double size;

  const _LaneDirectionIcon({
    required this.direction,
    required this.color,
    required this.size,
  });

  IconData _getIconForDirection(String direction) {
    switch (direction.toLowerCase()) {
      case 'left':
        return Icons.turn_left;
      case 'right':
        return Icons.turn_right;
      case 'through':
      case 'straight':
        return Icons.arrow_upward;
      case 'slight_left':
        return Icons.turn_slight_left;
      case 'slight_right':
        return Icons.turn_slight_right;
      case 'sharp_left':
        return Icons.turn_sharp_left;
      case 'sharp_right':
        return Icons.turn_sharp_right;
      case 'uturn':
      case 'u_turn':
        return Icons.u_turn_left;
      case 'merge_left':
        return Icons.merge_left;
      case 'merge_right':
        return Icons.merge_right;
      case 'fork_left':
        return Icons.call_split;
      case 'fork_right':
        return Icons.call_split;
      default:
        return Icons.arrow_upward;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Icon(
      _getIconForDirection(direction),
      size: size,
      color: color,
    );
  }
}