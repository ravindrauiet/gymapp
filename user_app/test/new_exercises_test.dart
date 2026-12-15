// New ProveIt exercises (Dec 2026): lunges, jumping jacks, high knees, glute bridges.
// Synthetic pose frames (pixels, y grows downwards); torso (shoulder→hip) = 100 px.
import 'package:fitkey_user/screens/arena/rep_counter.dart';
import 'package:flutter_test/flutter_test.dart';

/// Feeds [frames] (each held for [holdMs]) to a fresh counter and returns it.
RepCounter _run(String id, List<PoseFrame> frames, {int holdMs = 500}) {
  final c = RepCounter.forExercise(id);
  var t = Duration.zero;
  for (final f in frames) {
    for (var i = 0; i < holdMs ~/ 100; i++) {
      t += const Duration(milliseconds: 100);
      c.update(f, t);
    }
  }
  return c;
}

List<PoseFrame> _reps(PoseFrame start, PoseFrame end, int n) => [start, start, for (var i = 0; i < n; i++) ...[end, start]];

// ------------------------------------------------------------------------------------------------- jumping jacks
PoseFrame _jack({required bool handsUp, required bool feetWide}) => {
      Joint.nose: Pt(200, 160, 0.9),
      Joint.leftShoulder: Pt(180, 200, 0.9),
      Joint.rightShoulder: Pt(220, 200, 0.9),
      Joint.leftHip: Pt(185, 300, 0.9),
      Joint.rightHip: Pt(215, 300, 0.9),
      Joint.leftWrist: handsUp ? Pt(150, 110, 0.9) : Pt(170, 320, 0.9),
      Joint.rightWrist: handsUp ? Pt(250, 110, 0.9) : Pt(230, 320, 0.9),
      Joint.leftKnee: Pt(feetWide ? 170 : 190, 400, 0.9),
      Joint.rightKnee: Pt(feetWide ? 230 : 210, 400, 0.9),
      Joint.leftAnkle: Pt(feetWide ? 150 : 190, 500, 0.9),
      Joint.rightAnkle: Pt(feetWide ? 250 : 210, 500, 0.9),
    };

// ------------------------------------------------------------------------------------------------- high knees
PoseFrame _knees({bool leftUp = false, bool rightUp = false, double upY = 300, bool lying = false}) {
  if (lying) {
    return {
      Joint.leftShoulder: Pt(100, 400, 0.9),
      Joint.rightShoulder: Pt(100, 405, 0.9),
      Joint.leftHip: Pt(200, 400, 0.9),
      Joint.rightHip: Pt(200, 405, 0.9),
      Joint.leftKnee: Pt(leftUp ? 230 : 300, leftUp ? 300 : 400, 0.9),
      Joint.rightKnee: Pt(300, 405, 0.9),
    };
  }
  return {
    Joint.leftShoulder: Pt(180, 200, 0.9),
    Joint.rightShoulder: Pt(220, 200, 0.9),
    Joint.leftHip: Pt(185, 300, 0.9),
    Joint.rightHip: Pt(215, 300, 0.9),
    Joint.leftKnee: Pt(185, leftUp ? upY : 390, 0.9),
    Joint.rightKnee: Pt(215, rightUp ? upY : 390, 0.9),
  };
}

// ------------------------------------------------------------------------------------------------- lunges
PoseFrame _standing() => {
      Joint.leftShoulder: Pt(200, 200, 0.9),
      Joint.rightShoulder: Pt(202, 200, 0.9),
      Joint.leftHip: Pt(200, 300, 0.9),
      Joint.rightHip: Pt(202, 300, 0.9),
      Joint.leftKnee: Pt(200, 400, 0.9),
      Joint.rightKnee: Pt(202, 400, 0.9),
      Joint.leftAnkle: Pt(200, 500, 0.9),
      Joint.rightAnkle: Pt(202, 500, 0.9),
    };

/// Bottom of a lunge: left (front) knee ~93°, right (back) knee bent behind, feet split 200 px.
PoseFrame _lungeDown() => {
      Joint.leftShoulder: Pt(200, 280, 0.9),
      Joint.rightShoulder: Pt(202, 280, 0.9),
      Joint.leftHip: Pt(200, 380, 0.9),
      Joint.rightHip: Pt(202, 380, 0.9),
      Joint.leftKnee: Pt(290, 385, 0.9),
      Joint.leftAnkle: Pt(290, 480, 0.9),
      Joint.rightKnee: Pt(150, 470, 0.9),
      Joint.rightAnkle: Pt(90, 480, 0.9),
    };

/// A squat with the feet together (both knees ~95°): not a lunge.
PoseFrame _squatDown() => {
      Joint.leftShoulder: Pt(220, 280, 0.9),
      Joint.rightShoulder: Pt(222, 280, 0.9),
      Joint.leftHip: Pt(200, 380, 0.9),
      Joint.rightHip: Pt(202, 380, 0.9),
      Joint.leftKnee: Pt(290, 385, 0.9),
      Joint.rightKnee: Pt(292, 385, 0.9),
      Joint.leftAnkle: Pt(290, 480, 0.9),
      Joint.rightAnkle: Pt(292, 480, 0.9),
    };

// ------------------------------------------------------------------------------------------------- glute bridges
PoseFrame _bridge({required bool up, bool standing = false}) {
  if (standing) {
    return {
      Joint.leftShoulder: Pt(200, 100, 0.9),
      Joint.leftHip: Pt(200, up ? 300 : 280, 0.9),
      Joint.leftKnee: Pt(up ? 200 : 260, 450, 0.9),
    };
  }
  return {
    Joint.leftShoulder: Pt(100, 400, 0.9),
    Joint.leftHip: Pt(250, up ? 350 : 430, 0.9),
    Joint.leftKnee: Pt(350, 330, 0.9),
  };
}

void main() {
  group('jumping jacks', () {
    final closed = _jack(handsUp: false, feetWide: false);
    test('counts full jacks', () {
      expect(_run('jumping_jacks', _reps(closed, _jack(handsUp: true, feetWide: true), 5)).reps, 5);
    });
    test('arms only or legs only are partial reps, not counted', () {
      final arms = _run('jumping_jacks', _reps(closed, _jack(handsUp: true, feetWide: false), 3));
      expect(arms.reps, 0);
      expect(arms.partialReps, 3);
      final legs = _run('jumping_jacks', _reps(closed, _jack(handsUp: false, feetWide: true), 3));
      expect(legs.reps, 0);
      expect(legs.partialReps, 3);
    });
  });

  group('high knees', () {
    final stand = _knees();
    test('counts every knee that reaches hip height, left and right', () {
      final frames = [stand, stand, for (var i = 0; i < 5; i++) ...[_knees(leftUp: true), stand, _knees(rightUp: true), stand]];
      expect(_run('high_knees', frames, holdMs: 300).reps, 10);
    });
    test('knees that stop short of hip height are not counted', () {
      final frames = [stand, stand, for (var i = 0; i < 4; i++) ...[_knees(leftUp: true, upY: 345), stand]];
      final c = _run('high_knees', frames, holdMs: 300);
      expect(c.reps, 0);
      expect(c.partialReps, greaterThanOrEqualTo(3));
    });
    test('lying leg raises do not count', () {
      final frames = [for (var i = 0; i < 5; i++) ...[_knees(lying: true, leftUp: true), _knees(lying: true)]];
      expect(_run('high_knees', frames, holdMs: 300).reps, 0);
    });
  });

  group('lunges', () {
    test('counts lunges with the feet split', () {
      expect(_run('lunges', _reps(_standing(), _lungeDown(), 4)).reps, 4);
    });
    test('squats with the feet together are partial reps, not lunges', () {
      final c = _run('lunges', _reps(_standing(), _squatDown(), 3));
      expect(c.reps, 0);
      expect(c.partialReps, 3);
    });
  });

  group('glute bridges', () {
    test('counts bridges: hips down → hips up in line → down', () {
      expect(_run('glute_bridges', _reps(_bridge(up: false), _bridge(up: true), 5)).reps, 5);
    });
    test('standing and pushing the hips forward does not count', () {
      expect(_run('glute_bridges', _reps(_bridge(up: false, standing: true), _bridge(up: true, standing: true), 4)).reps, 0);
    });
  });
}
