import 'package:device_preview_plus/device_preview_plus.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const sizes = {
  "iPhone 17e": Size(390, 844),
  "iPhone 16e": Size(390, 844),
  "iPhone 17": Size(402, 874),
  "iPhone 17 Pro": Size(402, 874),
  "iPhone 17 Pro Max": Size(440, 956),
  "iPhone 16": Size(393, 852),
  "iPhone 16 Pro": Size(402, 874),
  "iPhone 16 Pro Max": Size(440, 956),
  "iPhone 15": Size(393, 852),
  "iPhone 15 Pro": Size(393, 852),
  "iPhone 15 Pro Max": Size(430, 932),
  "iPhone 16 Plus": Size(430, 932),
  "iPhone 14": Size(390, 844),
  "iPhone 13": Size(390, 844),
  "iPhone SE (2022)": Size(375, 667),
  "Galaxy S26": Size(360, 780),
  "Galaxy S26 Ultra": Size(412, 891),
  "Galaxy S26 FE": Size(384, 832),
  "Galaxy S25": Size(360, 780),
  "Galaxy S25 Ultra": Size(412, 891),
  "Galaxy S25 FE": Size(384, 832),
  "Galaxy S24": Size(360, 780),
  "Galaxy S24 Ultra": Size(412, 915),
  "Galaxy S24 FE": Size(384, 832),
  "Galaxy A16": Size(384, 832),
  "Galaxy A56": Size(384, 832),
  "Pixel 9": Size(412, 923),
  "Pixel 10 Pro": Size(412, 923),
  "Redmi Note 14": Size(393, 873),
  "iPad mini (A17 Pro)": Size(744, 1133),
  "iPad Air 11″": Size(820, 1180),
  "iPad Pro 13″": Size(1032, 1376),
  "Galaxy Tab A9": Size(600, 1005),
  "Pixel Tablet": Size(800, 1280),
  "Galaxy Tab S10+": Size(876, 1400),
};

void main() {
  testWidgets('Default selector includes every CepView profile once', (
    tester,
  ) async {
    final store = DevicePreviewStore(
      defaultDevice: Devices.ios.iPhone13,
      preferredLocales: const [Locale('en')],
      storage: DevicePreviewStorage.none(),
    );
    await tester.pumpAndSettle();
    addTearDown(store.dispose);
    expect(CepViewDevices.all, hasLength(35));
    expect(CepViewPhones.all, hasLength(29));
    expect(store.devices, containsAll(Devices.all));
    expect(
      store.devices.map((d) => d.identifier.toString()).toSet(),
      hasLength(store.devices.length),
    );
    for (final device in CepViewDevices.all) {
      expect(device.screenSize, sizes[device.name], reason: device.name);
      expect(store.devices.where((d) => d.name == device.name), hasLength(1));
      store.selectDevice(device.identifier);
      expect(store.deviceInfo, device);
    }
  });
  testWidgets('Frame renders both orientations with matching metrics', (
    tester,
  ) async {
    for (final device in CepViewDevices.all) {
      for (final orientation in Orientation.values) {
        final rotated = orientation == Orientation.landscape;
        late MediaQueryData metrics;
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: MediaQuery(
              data: const MediaQueryData(),
              child: DeviceFrame(
                device: device,
                orientation: orientation,
                screen: Builder(
                  builder: (context) {
                    metrics = MediaQuery.of(context);
                    return const SizedBox.expand();
                  },
                ),
              ),
            ),
          ),
        );
        expect(tester.takeException(), isNull, reason: device.name);
        expect(
          metrics.size,
          rotated ? device.screenSize.flipped : device.screenSize,
        );
        expect(
          metrics.padding,
          rotated ? device.rotatedSafeAreas : device.safeAreas,
        );
        expect(metrics.devicePixelRatio, device.pixelRatio);
      }
    }
  });
  test('16e and 17e have the notched screen and distinct saved selections', () {
    for (final device in [CepViewPhones.iPhone16e, CepViewPhones.iPhone17e]) {
      expect(device.screenPath, same(Devices.ios.iPhone13.screenPath));
      expect(device.safeAreas, const EdgeInsets.only(top: 47, bottom: 34));
      expect(device.pixelRatio, 3);
      expect(
        device.identifier.name,
        device.name.toLowerCase().replaceAll(' ', '-'),
      );
    }
  });

  test('Camera cutouts stay above the safe content', () {
    for (final d in [
      CepViewPhones.iPhone17ProMax,
      CepViewPhones.galaxyS25,
      CepViewPhones.galaxyA16,
    ]) {
      final rect = d.screenPath.getBounds();
      expect(
        d.screenPath.contains(rect.topCenter + const Offset(0, 15)),
        isFalse,
      );
      expect(
        d.screenPath.contains(rect.topCenter + Offset(0, d.safeAreas.top + 1)),
        isTrue,
      );
    }
  });
}
