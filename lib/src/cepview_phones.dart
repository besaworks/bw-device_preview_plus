import 'package:device_frame_plus/device_frame_plus.dart';
import 'package:flutter/widgets.dart';

/// Phone profiles matching CepView's logical viewport dimensions.
///
/// The Android densities and system insets approximate one display setting.
/// Galaxy S26 FE uses the estimated size from CepView.
abstract final class CepViewPhones {
  static final iPhone17 = _island('17', 402, 874);
  static final iPhone17Pro = _island('17 Pro', 402, 874);
  static final iPhone17ProMax = _island('17 Pro Max', 440, 956);
  static final iPhone16 = _island('16', 393, 852);
  static final iPhone16Pro = _island('16 Pro', 402, 874);
  static final iPhone16ProMax = _island('16 Pro Max', 440, 956);
  static final iPhone15 = _island('15', 393, 852);
  static final iPhone15Pro = _island('15 Pro', 393, 852);
  static final iPhone15ProMax = _island('15 Pro Max', 430, 932);
  static final iPhone16Plus = _island('16 Plus', 430, 932);

  // These models share their display shapes with existing device_frame_plus assets.
  static final iPhone13 = Devices.ios.iPhone13;
  static final iPhone14 = _notched('14');
  static final iPhone16e = _notched('16e');
  static final iPhone17e = _notched('17e');

  static DeviceInfo _notched(String model) => iPhone13.copyWith(
    identifier: DeviceIdentifier(
      TargetPlatform.iOS,
      DeviceType.phone,
      'iphone-$model',
    ),
    name: 'iPhone $model',
  );

  static final iPhoneSE2022 = Devices.ios.iPhoneSE.copyWith(
    identifier: const DeviceIdentifier(
      TargetPlatform.iOS,
      DeviceType.phone,
      'iphone-se-2022',
    ),
    name: 'iPhone SE (2022)',
    rotatedSafeAreas: EdgeInsets.zero,
  );

  static final galaxyS26 = _android('Galaxy S26', 360, 780, 3);
  static final galaxyS26Ultra = _android(
    'Galaxy S26 Ultra',
    412,
    891,
    3.5,
    radius: 18,
  );
  static final galaxyS26FE = _android('Galaxy S26 FE', 384, 832, 2.8125);
  static final galaxyS25 = _android('Galaxy S25', 360, 780, 3);
  static final galaxyS25Ultra = _android(
    'Galaxy S25 Ultra',
    412,
    891,
    3.5,
    radius: 14,
  );
  static final galaxyS25FE = _android('Galaxy S25 FE', 384, 832, 2.8125);
  static final galaxyS24 = _android('Galaxy S24', 360, 780, 3);
  static final galaxyS24Ultra = _android(
    'Galaxy S24 Ultra',
    412,
    915,
    3.5,
    radius: 5,
  );
  static final galaxyS24FE = _android('Galaxy S24 FE', 384, 832, 2.8125);
  static final galaxyA16 = _android(
    'Galaxy A16',
    384,
    832,
    2.8125,
    notch: true,
  );
  static final galaxyA56 = _android('Galaxy A56', 384, 832, 2.8125);
  static final pixel9 = _android('Pixel 9', 412, 923, 2.625);
  static final pixel10Pro = _android('Pixel 10 Pro', 412, 923, 3.125);
  static final redmiNote14 = _android('Redmi Note 14', 393, 873, 2.75);

  static final all = List<DeviceInfo>.unmodifiable([
    iPhone17,
    iPhone17Pro,
    iPhone17ProMax,
    iPhone17e,
    iPhone16,
    iPhone16Pro,
    iPhone16ProMax,
    iPhone16e,
    iPhone16Plus,
    iPhone15,
    iPhone15Pro,
    iPhone15ProMax,
    iPhone14,
    iPhone13,
    iPhoneSE2022,
    galaxyS26,
    galaxyS26Ultra,
    galaxyS26FE,
    galaxyS25,
    galaxyS25Ultra,
    galaxyS25FE,
    galaxyS24,
    galaxyS24Ultra,
    galaxyS24FE,
    galaxyA16,
    galaxyA56,
    pixel9,
    pixel10Pro,
    redmiNote14,
  ]);

  static DeviceInfo _island(String model, double width, double height) {
    final top = height == 874 || height == 956 ? 62.0 : 59.0;
    return _phone(
      name: 'iPhone $model',
      size: Size(width, height),
      ratio: 3,
      radius: 53,
      cutout: _Cutout.island,
      portrait: EdgeInsets.only(top: top, bottom: 34),
      landscape: EdgeInsets.only(left: top, right: top, bottom: 21),
    );
  }

  static DeviceInfo _android(
    String name,
    double width,
    double height,
    double ratio, {
    double radius = 32,
    bool notch = false,
  }) {
    return _phone(
      name: name,
      size: Size(width, height),
      ratio: ratio,
      radius: radius,
      cutout: notch ? _Cutout.notch : _Cutout.camera,
      portrait: const EdgeInsets.only(top: 30, bottom: 22),
      landscape: const EdgeInsets.only(left: 24, right: 24, bottom: 18),
    );
  }

  static DeviceInfo _phone({
    required String name,
    required Size size,
    required double ratio,
    required double radius,
    required _Cutout cutout,
    required EdgeInsets portrait,
    required EdgeInsets landscape,
  }) {
    final center = size.width / 2 + _bezel;
    final screen = Rect.fromLTWH(_bezel, _bezel, size.width, size.height);
    final path = Path()
      ..fillType = PathFillType.evenOdd
      ..addRRect(RRect.fromRectAndRadius(screen, Radius.circular(radius)));
    switch (cutout) {
      case _Cutout.island:
        path.addRRect(
          RRect.fromLTRBR(
            center - 62,
            _bezel + 11,
            center + 62,
            _bezel + 47,
            const Radius.circular(18),
          ),
        );
      case _Cutout.notch:
        path.moveTo(center - 17, _bezel);
        path.cubicTo(
          center - 9,
          _bezel,
          center - 11,
          _bezel + 18,
          center,
          _bezel + 18,
        );
        path.cubicTo(
          center + 11,
          _bezel + 18,
          center + 9,
          _bezel,
          center + 17,
          _bezel,
        );
        path.close();
      case _Cutout.camera:
        path.addOval(
          Rect.fromCircle(center: Offset(center, _bezel + 15), radius: 6),
        );
    }
    return DeviceInfo(
      identifier: DeviceIdentifier(
        cutout == _Cutout.island ? TargetPlatform.iOS : TargetPlatform.android,
        DeviceType.phone,
        name.toLowerCase().replaceAll(' ', '-'),
      ),
      name: name,
      screenSize: size,
      frameSize: Size(size.width + 2 * _bezel, size.height + 2 * _bezel),
      screenPath: path,
      framePainter: _PhoneFrame(radius),
      pixelRatio: ratio,
      safeAreas: portrait,
      rotatedSafeAreas: landscape,
    );
  }
}

enum _Cutout { island, notch, camera }

const _bezel = 10.0;

class _PhoneFrame extends CustomPainter {
  const _PhoneFrame(this.radius);
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final body = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius + _bezel),
    );
    canvas.drawRRect(body, Paint()..color = const Color(0xff777885));
    canvas.drawRRect(body.deflate(2), Paint()..color = const Color(0xff101014));
  }

  @override
  bool shouldRepaint(_PhoneFrame oldDelegate) => oldDelegate.radius != radius;
}
