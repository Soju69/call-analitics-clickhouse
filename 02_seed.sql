-- Deterministic generated data only. Init runs on the first bootstrap of the
-- demo volume; re-running the initializer manually would append duplicates.
INSERT INTO call_demo.calls
SELECT
    number + 1,
    1 + number % 12,
    toDateTime('2026-01-01 00:00:00', 'UTC') + toIntervalSecond(intDiv(number * 86400, 2048)),
    arrayElement(['mango', 'onlinepbx', 'other'], toUInt32(intDiv(number, 19) % 3 + 1)),
    if(number % 23 = 0, 'failed', 'processed'),
    15 + (number * 11) % 470,
    if(number % 23 = 0, NULL, 40000 + (number * 97) % 240000)
FROM numbers(122880);
