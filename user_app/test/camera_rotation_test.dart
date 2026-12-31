// ProveIt camera rotation for the member's chosen view (Google's ML Kit formula). Portrait must give exactly the
// sensor's own value — what the app has always used, so push-ups / squats / plank behave exactly as before.
import 'package:fitkey_user/screens/arena/arena_camera_mobile.dart' show mlKitRotationDegrees;
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('portrait is unchanged: the rotation is the sensor orientation, front or rear', () {
    for (final s in [0, 90, 180, 270]) {
      expect(mlKitRotationDegrees(sensorOrientation: s, frontCamera: false, viewDegrees: 0), s);
      expect(mlKitRotationDegrees(sensorOrientation: s, frontCamera: true, viewDegrees: 0), s);
    }
  });

  test('landscape on a typical phone (rear sensor 90°, front sensor 270°) gives an upright landscape image', () {
    // Turned left (landscapeLeft, 90°): no rotation needed for either camera.
    expect(mlKitRotationDegrees(sensorOrientation: 90, frontCamera: false, viewDegrees: 90), 0);
    expect(mlKitRotationDegrees(sensorOrientation: 270, frontCamera: true, viewDegrees: 90), 0);
    // Turned right (landscapeRight, 270°): the image is upside down → 180°.
    expect(mlKitRotationDegrees(sensorOrientation: 90, frontCamera: false, viewDegrees: 270), 180);
    expect(mlKitRotationDegrees(sensorOrientation: 270, frontCamera: true, viewDegrees: 270), 180);
  });

  test('always a valid ML Kit rotation', () {
    for (final s in [0, 90, 180, 270]) {
      for (final v in [0, 90, 270]) {
        for (final front in [true, false]) {
          expect([0, 90, 180, 270], contains(mlKitRotationDegrees(sensorOrientation: s, frontCamera: front, viewDegrees: v)));
        }
      }
    }
  });
}
