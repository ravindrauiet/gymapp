// Plank with the legs out of the frame (portrait phone too close to fit the whole body sideways): the timer must
// still run on a good plank, judged from shoulders, hips and elbows only, and never on lying flat.
import 'dart:math' as math;

import 'package:fitkey_user/screens/arena/rep_counter.dart';
import 'package:flutter_test/flutter_test.dart';

import 'proveit/pose_sim.dart';
import 'proveit/scenarios.dart';

const _legs = {Joint.leftKnee, Joint.rightKnee, Joint.leftAnkle, Joint.rightAnkle};

/// Same frames as the camera would give if knees and feet were cut off by the frame edge.
List<SimFrame> _noLegs(List<SimFrame> frames) => [
      for (final f in frames)
        SimFrame(f.t, f.pose == null ? null : {for (final e in f.pose!.entries) if (!_legs.contains(e.key)) e.key: e.value}),
    ];

List<PlankCounter> _runs(String name, List<Seg> Function(Person p) build) => [
      for (var i = 0; i < 10; i++)
        () {
          final r = math.Random(7000 + i * 31 + name.length);
          final p = Person(r);
          final frames = render(build(p), Cam.plankSide(dist: 2.4 + 0.8 * r.nextDouble(), height: 0.2 + 0.3 * r.nextDouble()),
              View.side, r, noise: const Noise(), fps: 12);
          return runCounter('plank', _noLegs(frames)) as PlankCounter;
        }(),
    ];

void main() {
  group('plank, legs out of frame (upper-body mode)', () {
    test('a 60 s forearm plank reads about 60 s', () {
      for (final c in _runs('hold', (p) => plankHold(p, 60))) {
        expect(c.torsoMode, isTrue);
        expect(c.reps, inInclusiveRange(58, 62), reason: 'held ${c.heldSeconds}');
      }
    });

    test('lying flat on the floor never runs the timer', () {
      for (final c in _runs('lying', (p) => [Seg(30, (_) => lyingProne(p))])) {
        expect(c.reps, 0);
      }
    });

    test('kneeling upright never runs the timer', () {
      for (final c in _runs('kneel', (p) => [Seg(30, (_) => kneelUp(p))])) {
        expect(c.reps, 0);
      }
    });
  });
}
