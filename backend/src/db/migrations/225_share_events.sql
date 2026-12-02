-- Shares of ProveIt cards (and other in-app content) to FitFeed / WhatsApp / Instagram / other apps.
-- Lets the admin see what members share and where (Live activity, member profile). Idempotent and additive.
CREATE TABLE IF NOT EXISTS share_events (
  id           BIGSERIAL PRIMARY KEY,
  user_id      UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  kind         VARCHAR(20) NOT NULL DEFAULT 'proveit',   -- proveit | post | venue | referral …
  channel      VARCHAR(20) NOT NULL CHECK (channel IN ('fitfeed', 'whatsapp', 'instagram', 'other')),
  ref_id       VARCHAR(80),                              -- exercise id / post id …
  title        VARCHAR(160),                             -- e.g. "Level 1 complete · Squats 25 reps"
  feed_post_id UUID REFERENCES feed_posts(id) ON DELETE SET NULL,
  created_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS share_events_user_idx ON share_events (user_id, created_at DESC);
CREATE INDEX IF NOT EXISTS share_events_time_idx ON share_events (created_at DESC);
