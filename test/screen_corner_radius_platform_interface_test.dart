import 'package:flutter_test/flutter_test.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:screen_corner_radius/src/screen_corner_radius_method_channel.dart';
import 'package:screen_corner_radius/src/screen_corner_radius_platform_interface.dart';
import 'package:screen_corner_radius/src/screen_radius.dart';

/// A platform that extends the interface without overriding anything.
class _UnimplementedPlatform extends ScreenCornerRadiusPlatform {}

/// A platform that extends the interface and returns a fixed radius.
class _FixedPlatform extends ScreenCornerRadiusPlatform {
  @override
  Future<ScreenRadius?> getScreenCornerRadius() async => ScreenRadius.value(42);
}

/// A platform that implements the interface without extending it.
class _ImplementingPlatform implements ScreenCornerRadiusPlatform {
  @override
  Future<ScreenRadius?> getScreenCornerRadius() async => null;
}

/// A mock that implements the interface, allowed by the mixin.
class _MockPlatform
    with MockPlatformInterfaceMixin
    implements ScreenCornerRadiusPlatform {
  @override
  Future<ScreenRadius?> getScreenCornerRadius() async => ScreenRadius.value(7);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final ScreenCornerRadiusPlatform initialPlatform =
      ScreenCornerRadiusPlatform.instance;

  tearDown(() {
    ScreenCornerRadiusPlatform.instance = initialPlatform;
  });

  group('ScreenCornerRadiusPlatform', () {
    group('instance', () {
      test('defaults to $MethodChannelScreenCornerRadius', () {
        expect(initialPlatform, isA<MethodChannelScreenCornerRadius>());
      });

      test('accepts a platform that extends the interface', () async {
        final platform = _FixedPlatform();
        ScreenCornerRadiusPlatform.instance = platform;

        expect(ScreenCornerRadiusPlatform.instance, same(platform));
        expect(
          await ScreenCornerRadiusPlatform.instance.getScreenCornerRadius(),
          ScreenRadius.value(42),
        );
      });

      test('accepts a mock that uses MockPlatformInterfaceMixin', () async {
        final platform = _MockPlatform();
        ScreenCornerRadiusPlatform.instance = platform;

        expect(ScreenCornerRadiusPlatform.instance, same(platform));
        expect(
          await ScreenCornerRadiusPlatform.instance.getScreenCornerRadius(),
          ScreenRadius.value(7),
        );
      });

      test('rejects a platform that only implements the interface', () {
        expect(
          () => ScreenCornerRadiusPlatform.instance = _ImplementingPlatform(),
          throwsA(isA<AssertionError>()),
        );
        expect(ScreenCornerRadiusPlatform.instance, same(initialPlatform));
      });
    });

    group('getScreenCornerRadius()', () {
      test('throws UnimplementedError when not overridden', () {
        expect(
          () => _UnimplementedPlatform().getScreenCornerRadius(),
          throwsA(isA<UnimplementedError>()),
        );
      });
    });
  });
}
