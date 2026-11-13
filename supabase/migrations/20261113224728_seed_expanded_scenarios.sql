/*
# Seed expanded scenarios

Adds 4 new default scenarios with varied player counts using both original and newly seeded roles.

## New Scenarios
1. بازی ۱۰ نفره پیشرفته — 3 mafia, 7 citizen (10 players)
2. بازی ۱۲ نفره حرفه‌ای — 4 mafia, 7 citizen, 1 independent (12 players)
3. بازی ۱۵ نفره هیجان‌انگیز — 5 mafia, 9 citizen, 1 independent (15 players)
4. بازی ۱۷ نفره کامل — 6 mafia, 9 citizen, 1 independent, 1 faceless (17 players)

## Security — No policy changes. Existing RLS covers new rows.
## Notes — Uses WHERE NOT EXISTS for idempotency. Role IDs looked up by name for rebuild safety.
*/

INSERT INTO scenarios (name, description, role_ids, is_default)
SELECT
  'بازی ۱۰ نفره پیشرفته',
  'بازی پیشرفته با نقش‌های بمب‌گذار، ناتو و فدایی',
  jsonb_build_array(
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'پدرخوانده'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'ناتو'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'بمب‌گذار'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'کارآگاه'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'دکتر'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'نگهبان'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'فدایی'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'شهروند'), 'count', 3)
  ),
  true
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE name = 'بازی ۱۰ نفره پیشرفته');

INSERT INTO scenarios (name, description, role_ids, is_default)
SELECT
  'بازی ۱۲ نفره حرفه‌ای',
  'شامل طغیانگر، جوکر، ناتاشا و افسونگر',
  jsonb_build_array(
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'پدرخوانده'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'جوکر'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'ناتاشا'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'افسونگر'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'کارآگاه'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'دکتر'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'تک‌تیرانداز'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'بازپرس'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'شهردار'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'شهروند'), 'count', 2),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'طغیانگر'), 'count', 1)
  ),
  true
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE name = 'بازی ۱۲ نفره حرفه‌ای');

INSERT INTO scenarios (name, description, role_ids, is_default)
SELECT
  'بازی ۱۵ نفره هیجان‌انگیز',
  'بازی بزرگ با کلاید، پانیشر، تفنگدار و کشیش',
  jsonb_build_array(
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'پدرخوانده'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'اسکارلت'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'ناتو'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'ناتاشا'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'پانیشر'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'کارآگاه'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'دکتر'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'تک‌تیرانداز'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'بازپرس'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'تفنگدار'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'کشیش'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'زره‌پوش'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'نگهبان'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'شهروند'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'کلاید'), 'count', 1)
  ),
  true
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE name = 'بازی ۱۵ نفره هیجان‌انگیز');

INSERT INTO scenarios (name, description, role_ids, is_default)
SELECT
  'بازی ۱۷ نفره کامل',
  'بزرگ‌ترین بازی با بابانوئل، مجهول، لکتر و بمب‌گذار',
  jsonb_build_array(
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'پدرخوانده'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'اسکارلت'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'ناتو'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'ناتاشا'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'بمب‌گذار'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'لکتر'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'کارآگاه'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'دکتر'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'تک‌تیرانداز'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'بازپرس'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'تفنگدار'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'کشیش'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'زره‌پوش'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'نگهبان'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'شهروند'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'بابانوئل'), 'count', 1),
    jsonb_build_object('role_id', (SELECT id FROM roles WHERE name = 'مجهول'), 'count', 1)
  ),
  true
WHERE NOT EXISTS (SELECT 1 FROM scenarios WHERE name = 'بازی ۱۷ نفره کامل');
