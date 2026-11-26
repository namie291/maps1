import 'package:flutter/material.dart';

class MapControls extends StatelessWidget {
  final VoidCallback onThemeToggle;
  final VoidCallback onCenterUser;
  final bool isDarkMode;
  final bool isTracking;

  const MapControls({
    super.key,
    required this.onThemeToggle,
    required this.onCenterUser,
    required this.isDarkMode,
    required this.isTracking,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        // Theme toggle
        _ControlButton(
          icon: isDarkMode ? Icons.light_mode : Icons.dark_mode,
          onPressed: onThemeToggle,
          tooltip: isDarkMode ? 'Light mode' : 'Dark mode',
        ),

        const Spacer(),

        // Location tracking status
        if (isTracking)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.gps_fixed,
                  size: 16,
                  color: theme.colorScheme.onPrimaryContainer,
                ),
                const SizedBox(width: 6),
                Text(
                  'Tracking',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

        const SizedBox(width: 12),

        // Center on user
        _ControlButton(
          icon: Icons.my_location,
          onPressed: onCenterUser,
          tooltip: 'Center on location',
        ),
      ],
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final String tooltip;

  const _ControlButton({
    required this.icon,
    required this.onPressed,
    required this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Tooltip(
      message: tooltip,
      child: Material(
        color: theme.colorScheme.surface,
        elevation: 4,
        shadowColor: Colors.black.withOpacity(0.1),
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onPressed,
          customBorder: const CircleBorder(),
          child: Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            child: Icon(
              icon,
              size: 22,
              color: theme.colorScheme.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}