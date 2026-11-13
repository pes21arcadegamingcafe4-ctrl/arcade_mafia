/*
# Add mode and join_code columns to games table

1. Modified Tables
- `games`: Added `mode` (text, NOT NULL, DEFAULT 'offline') — stores whether the game is 'offline' (pass-the-device) or 'online' (room-based).
- `games`: Added `join_code` (text, NULLABLE) — a short unique code players use to join an online game room.

2. Security
- No policy changes. Existing RLS policies already allow anon + authenticated full CRUD.
- The new columns are covered by the existing GRANT on `games`.

3. Notes
- `mode` defaults to 'offline' so existing games created before this migration are treated as offline.
- `join_code` is only set for online games; offline games leave it NULL.
- A unique index on `join_code` (where NOT NULL) prevents duplicate room codes.
*/

ALTER TABLE games ADD COLUMN IF NOT EXISTS mode text NOT NULL DEFAULT 'offline';
ALTER TABLE games ADD COLUMN IF NOT EXISTS join_code text;

CREATE UNIQUE INDEX IF NOT EXISTS games_join_code_unique ON games (join_code) WHERE join_code IS NOT NULL;
