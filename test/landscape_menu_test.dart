import 'package:device_preview_plus/device_preview_plus.dart';
import 'package:device_preview_plus/src/views/tool_panel/tool_panel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const portrait = Size(1080, 2400);

  Future<void> openMenu(WidgetTester tester) async {
    tester.view
      ..physicalSize = portrait
      ..devicePixelRatio = 2.625;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      DevicePreview(
        storage: DevicePreviewStorage.none(),
        builder: (_) => const MaterialApp(home: Text('App')),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Device Preview'));
    await tester.pumpAndSettle();
  }

  testWidgets('Simulated landscape device stays above the open menu', (
    tester,
  ) async {
    await openMenu(tester);
    await tester.tap(find.text('Orientation'));
    await tester.pumpAndSettle();

    expect(
      tester.getRect(find.byType(DeviceFrame)).bottom,
      lessThanOrEqualTo(tester.getRect(find.byType(ToolPanel)).top),
    );
  });

  testWidgets('Menu does not cover the device after the host is rotated', (
    tester,
  ) async {
    await openMenu(tester);
    tester.view.physicalSize = portrait.flipped;
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(ToolPanel), findsOneWidget);
    expect(
      tester.getRect(find.byType(DeviceFrame)).right,
      lessThanOrEqualTo(tester.getRect(find.byType(ToolPanel)).left),
    );

    tester.view.physicalSize = portrait;
    await tester.pumpAndSettle();
    expect(find.byType(ToolPanel), findsNothing);
    await tester.tap(find.text('Device Preview'));
    await tester.pumpAndSettle();
    expect(find.byType(ToolPanel), findsOneWidget);
  });

  testWidgets('Open menu follows the height of a narrow rotated host', (
    tester,
  ) async {
    await openMenu(tester);
    tester.view.physicalSize = const Size(1680, 945);
    await tester.pumpAndSettle();

    expect(
      tester.getSize(find.byType(ToolPanel)).height,
      lessThanOrEqualTo(945 / 2.625 / 2),
    );
  });
}
