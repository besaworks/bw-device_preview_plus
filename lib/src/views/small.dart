import 'package:device_preview_plus/src/state/store.dart';
import 'package:device_preview_plus/src/views/theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'tool_panel/tool_panel.dart';

/// The tool layout when the screen is small.
class DevicePreviewSmallLayout extends StatefulWidget {
  /// Create a new panel from the given tools grouped as [slivers].
  const DevicePreviewSmallLayout({
    super.key,
    required this.scaffoldKey,
    required this.onMenuVisibleChanged,
    required this.slivers,
  });

  /// The maximum modal menu height, as a fraction of the screen height.
  static const double menuHeightFactor = 0.5;

  /// The key of the [Scaffold] that must be used to show the modal menu.
  final GlobalKey<ScaffoldState> scaffoldKey;

  /// Invoked each time the menu is shown or hidden.
  final ValueChanged<bool> onMenuVisibleChanged;

  /// The sections containing the tools.
  ///
  /// They must be [Sliver]s.
  final List<Widget> slivers;

  @override
  State<DevicePreviewSmallLayout> createState() =>
      _DevicePreviewSmallLayoutState();
}

class _DevicePreviewSmallLayoutState extends State<DevicePreviewSmallLayout> {
  PersistentBottomSheetController? _sheet;

  @override
  void dispose() {
    final sheet = _sheet;
    if (sheet != null) {
      // The large layout has its own panel, an open menu would cover the device.
      final scaffoldKey = widget.scaffoldKey;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (scaffoldKey.currentState != null) sheet.close();
      });
    }
    super.dispose();
  }

  Future<void> _showPanel() async {
    final onMenuVisibleChanged = widget.onMenuVisibleChanged;
    onMenuVisibleChanged(true);
    _sheet = widget.scaffoldKey.currentState?.showBottomSheet(
      (context) => ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight:
              MediaQuery.sizeOf(context).height *
              DevicePreviewSmallLayout.menuHeightFactor,
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(10),
            topRight: Radius.circular(10),
          ),
          child: ToolPanel(isModal: true, slivers: widget.slivers),
        ),
      ),
      constraints: const BoxConstraints(),
      backgroundColor: Colors.transparent,
    );
    await _sheet?.closed;
    _sheet = null;
    onMenuVisibleChanged(false);
  }

  @override
  Widget build(BuildContext context) {
    final toolbarTheme = context.select(
      (DevicePreviewStore store) => store.settings.toolbarTheme,
    );
    return Theme(
      data: toolbarTheme.asThemeData(),
      child: SafeArea(top: false, child: _BottomToolbar(showPanel: _showPanel)),
    );
  }
}

class _BottomToolbar extends StatelessWidget {
  const _BottomToolbar({required this.showPanel});

  final VoidCallback showPanel;

  @override
  Widget build(BuildContext context) {
    final isEnabled = context.select(
      (DevicePreviewStore store) => store.data.isEnabled,
    );
    return Material(
      child: ListTile(
        title: const Text('Device Preview'),
        onTap: isEnabled ? showPanel : null,
        leading: const Icon(Icons.tune),
        trailing: Switch(
          value: isEnabled,
          onChanged: (v) {
            final state = context.read<DevicePreviewStore>();
            state.data = state.data.copyWith(isEnabled: v);
          },
        ),
      ),
    );
  }
}
