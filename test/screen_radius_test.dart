import 'package:flutter_test/flutter_test.dart';
import 'package:screen_corner_radius/screen_corner_radius.dart';

void main() {
  const radius = ScreenRadius(
    topLeft: 1,
    topRight: 2,
    bottomLeft: 3,
    bottomRight: 4,
  );

  group('ScreenRadius', () {
    test('keeps the radius of every corner', () {
      expect(radius.topLeft, 1);
      expect(radius.topRight, 2);
      expect(radius.bottomLeft, 3);
      expect(radius.bottomRight, 4);
    });

    group('value()', () {
      test('applies one radius to all corners', () {
        final uniform = ScreenRadius.value(16);

        expect(uniform.topLeft, 16);
        expect(uniform.topRight, 16);
        expect(uniform.bottomLeft, 16);
        expect(uniform.bottomRight, 16);
      });
    });

    group('copyWith()', () {
      test('keeps all values without arguments', () {
        expect(radius.copyWith(), radius);
      });

      test('replaces only the given corners', () {
        final copy = radius.copyWith(topLeft: 10, bottomRight: 40);

        expect(
          copy,
          const ScreenRadius(
            topLeft: 10,
            topRight: 2,
            bottomLeft: 3,
            bottomRight: 40,
          ),
        );
      });

      test('replaces every corner', () {
        final copy = radius.copyWith(
          topLeft: 5,
          topRight: 6,
          bottomLeft: 7,
          bottomRight: 8,
        );

        expect(
          copy,
          const ScreenRadius(
            topLeft: 5,
            topRight: 6,
            bottomLeft: 7,
            bottomRight: 8,
          ),
        );
      });
    });

    group('==', () {
      test('is true for the same instance', () {
        expect(radius == radius, isTrue);
      });

      test('is true for equal values', () {
        expect(
          radius ==
              ScreenRadius(
                topLeft: radius.topLeft,
                topRight: radius.topRight,
                bottomLeft: radius.bottomLeft,
                bottomRight: radius.bottomRight,
              ),
          isTrue,
        );
      });

      test('is false when one corner differs', () {
        expect(radius == radius.copyWith(topLeft: 9), isFalse);
        expect(radius == radius.copyWith(topRight: 9), isFalse);
        expect(radius == radius.copyWith(bottomLeft: 9), isFalse);
        expect(radius == radius.copyWith(bottomRight: 9), isFalse);
      });
    });

    group('hashCode', () {
      test('is equal for equal values', () {
        expect(radius.copyWith().hashCode, radius.hashCode);
        expect(ScreenRadius.value(3).hashCode, ScreenRadius.value(3).hashCode);
      });
    });
  });
}
