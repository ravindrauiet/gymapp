-- ProveIt: pull-ups hidden for now (owner, Nov 2026) — camera counting isn't reliable enough yet.
-- Push-ups, squats and plank stay. Re-enable with: UPDATE arena_exercises SET active = true WHERE id = 'pullups';
-- Idempotent: only switches it off once (a later manual re-enable isn't undone because of the marker table check).
CREATE TABLE IF NOT EXISTS app_flags (key TEXT PRIMARY KEY, set_at TIMESTAMPTZ NOT NULL DEFAULT now());
DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM app_flags WHERE key = '224_hide_pullups') THEN
    UPDATE arena_exercises SET active = false WHERE id = 'pullups';
    INSERT INTO app_flags (key) VALUES ('224_hide_pullups');
  END IF;
END $$;
