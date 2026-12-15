-- ProveIt: four more no-equipment exercises the phone camera can count reliably (Dec 2026).
-- lunges · jumping_jacks · high_knees (every knee to hip height counts) · glute_bridges.
-- Idempotent and additive. Listed only to app 1.2.8+ (GET /arena/exercises?set=2), see routes/arena.js.
INSERT INTO arena_exercises (id, name, unit, levels, level_points, max_per_min, max_single, tagline, how_to, tips, sort, active) VALUES
  ('lunges', 'Lunges', 'reps', '{20,40,80}', '{10,25,60}', 50, 500,
   'Step, sink, stand. Front knee to 90° — either leg counts.',
   '{"Stand the phone upright at hip height, 2–3 m away and side-on to you, so your feet stay in view when you step forward.","Step one foot forward and lower until your front knee bends to about 90° and your back knee nears the floor.","Push back up to standing. Alternate legs or stay on one side — every full lunge counts."}',
   '{"Keep your chest up and your front knee over your ankle.","A squat with the feet together does not count — split your feet front to back.","Stand all the way up between lunges."}', 5, true),
  ('jumping_jacks', 'Jumping jacks', 'reps', '{30,60,120}', '{10,25,60}', 120, 2000,
   'The classic cardio burst. Hands overhead, feet wide — every rep.',
   '{"Stand the phone upright at waist height, 2.5–3 m in front of you, so your whole body and raised hands fit in view.","Start with feet together and arms by your sides.","Jump your feet wide while raising your hands overhead, then jump back."}',
   '{"Both parts count: hands all the way up AND feet wide.","Land softly on the balls of your feet.","Keep a steady rhythm — consistency beats a fast start."}', 6, true),
  ('high_knees', 'High knees', 'reps', '{50,100,200}', '{10,25,60}', 220, 4000,
   'Sprint on the spot. Every knee that reaches hip height counts.',
   '{"Stand the phone upright at waist height, 2–3 m in front of you (or to your side), with hips and knees in view.","Run on the spot, driving one knee up to hip height, then the other.","Each knee that reaches hip height counts as one rep."}',
   '{"Thighs parallel to the floor — lower knees are not counted.","Stay tall and pump your arms.","Land on the balls of your feet."}', 7, true),
  ('glute_bridges', 'Glute bridges', 'reps', '{20,40,80}', '{10,25,60}', 50, 600,
   'Hips up, squeeze, lower. Strong glutes, happy back.',
   '{"Stand the phone upright at floor level, about 2 m to your side, so your shoulders, hips and knees are in view.","Lie on your back with knees bent and feet flat on the floor, arms by your sides.","Lift your hips until your shoulders, hips and knees form a straight line, then lower them to the floor."}',
   '{"Squeeze your glutes at the top — the counter waits for a straight line.","Lower your hips all the way between reps.","Keep your feet flat and your head on the floor."}', 8, true)
ON CONFLICT (id) DO NOTHING;

ALTER TABLE arena_attempts DROP CONSTRAINT IF EXISTS arena_attempts_exercise_check;
ALTER TABLE arena_attempts ADD CONSTRAINT arena_attempts_exercise_check
  CHECK (exercise_id IN ('pushups', 'pullups', 'squats', 'plank', 'burpees', 'lunges', 'jumping_jacks', 'high_knees', 'glute_bridges'));
