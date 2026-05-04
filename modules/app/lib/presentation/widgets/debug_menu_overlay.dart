import 'package:app/dependency_injection/modules/router_module.dart';
import 'package:f_debug_menu/presentation/page/debug_menu/debug_menu_page.dart';
import 'package:flutter/material.dart';

enum DebugButtonPosition {
  topRight,
  topLeft,
  bottomRight,
  bottomLeft,
}

class DebugMenuOverlay extends StatefulWidget {
  final Widget child;

  const DebugMenuOverlay({
    required this.child,
    super.key,
  });

  @override
  State<DebugMenuOverlay> createState() => _DebugMenuOverlayState();
}

class _DebugMenuOverlayState extends State<DebugMenuOverlay> {
  DebugButtonPosition _position = DebugButtonPosition.topRight;

  @override
  Widget build(BuildContext context) => Stack(
      children: <Widget>[
        widget.child,
        _buildPositionedButton(),
      ],
    );

  Widget _buildPositionedButton() {
    const double margin = 10;
    final EdgeInsets padding = MediaQuery.of(context).padding;

    return Positioned(
      top: _position == DebugButtonPosition.topLeft || _position == DebugButtonPosition.topRight
          ? padding.top + margin
          : null,
      bottom: _position == DebugButtonPosition.bottomLeft || _position == DebugButtonPosition.bottomRight
          ? padding.bottom + margin
          : null,
      left: _position == DebugButtonPosition.topLeft || _position == DebugButtonPosition.bottomLeft
          ? margin
          : null,
      right: _position == DebugButtonPosition.topRight || _position == DebugButtonPosition.bottomRight
          ? margin
          : null,
      child: SafeArea(
        child: GestureDetector(
          onTap: () => showDebugMenu(rootNavigatorKey: rootNavigatorKey),
          onLongPress: () => _showPositionMenu(context),
          child: FloatingActionButton.small(
            heroTag: 'debug_menu_fab',
            onPressed: null, // Handle tap via GestureDetector to avoid conflicts
            backgroundColor: Colors.red.withValues(alpha: 0.4),
            child: const Icon(
              Icons.bug_report,
              color: Colors.white,
              size: 16,
            ),
          ),
        ),
      ),
    );
  }

  void _showPositionMenu(BuildContext context) {
    showDialog<void>(
      context: rootNavigatorKey.currentContext!,
      builder: (BuildContext context) => AlertDialog(
        title: const Text('Move Debug Button'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            _buildPositionOption(
              context,
              'Top Left',
              Icons.north_west,
              DebugButtonPosition.topLeft,
            ),
            _buildPositionOption(
              context,
              'Top Right',
              Icons.north_east,
              DebugButtonPosition.topRight,
            ),
            _buildPositionOption(
              context,
              'Bottom Left',
              Icons.south_west,
              DebugButtonPosition.bottomLeft,
            ),
            _buildPositionOption(
              context,
              'Bottom Right',
              Icons.south_east,
              DebugButtonPosition.bottomRight,
            ),
          ],
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  Widget _buildPositionOption(
    BuildContext context,
    String label,
    IconData icon,
    DebugButtonPosition position,
  ) {
    final bool isSelected = _position == position;

    return ListTile(
      leading: Icon(
        icon,
        color: isSelected ? Theme.of(context).colorScheme.primary : null,
      ),
      title: Text(
        label,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? Theme.of(context).colorScheme.primary : null,
        ),
      ),
      trailing: isSelected ? Icon(
        Icons.check,
        color: Theme.of(context).colorScheme.primary,
      ) : null,
      onTap: () {
        setState(() {
          _position = position;
        });
        Navigator.of(context).pop();
      },
    );
  }
}
