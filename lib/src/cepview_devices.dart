import 'package:device_frame_plus/device_frame_plus.dart';
import 'package:flutter/widgets.dart';

import 'cepview_phones.dart';

/// The 27 phones and six tablets from CepView, in logical pixels.
abstract final class CepViewDevices {
  static final iPadMini = _tablet(
    'ipad-mini-a17-pro',
    'iPad mini (A17 Pro)',
    744,
    1133,
    2,
    ios: true,
  );
  static final iPadAir11 = _tablet(
    'ipad-air-11',
    'iPad Air 11″',
    820,
    1180,
    2,
    ios: true,
  );
  static final iPadPro13 = _tablet(
    'ipad-pro-13',
    'iPad Pro 13″',
    1032,
    1376,
    2,
    ios: true,
  );
  static final galaxyTabA9 = _tablet(
    'galaxy-tab-a9',
    'Galaxy Tab A9',
    600,
    1005,
    1.333,
  );
  static final pixelTablet = _tablet(
    'pixel-tablet',
    'Pixel Tablet',
    800,
    1280,
    2,
  );
  static final galaxyTabS10Plus = _tablet(
    'galaxy-tab-s10-plus',
    'Galaxy Tab S10+',
    876,
    1400,
    2,
  );

  static final tablets = List<DeviceInfo>.unmodifiable([
    iPadMini,
    iPadAir11,
    iPadPro13,
    galaxyTabA9,
    pixelTablet,
    galaxyTabS10Plus,
  ]);

  static final all = List<DeviceInfo>.unmodifiable([
    ...CepViewPhones.all,
    ...tablets,
  ]);

  static DeviceInfo _tablet(
    String id,
    String name,
    double width,
    double height,
    double ratio, {
    bool ios = false,
  }) {
    final insets = ios
        ? const EdgeInsets.only(top: 24, bottom: 20)
        : const EdgeInsets.only(top: 24, bottom: 22);
    return DeviceInfo.genericTablet(
      platform: ios ? TargetPlatform.iOS : TargetPlatform.android,
      id: id,
      name: name,
      screenSize: Size(width, height),
      pixelRatio: ratio,
      safeAreas: insets,
      rotatedSafeAreas: insets,
    );
  }
}
