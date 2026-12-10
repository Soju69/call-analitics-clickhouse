SELECT throwIf(
    count() != 122880
    OR uniqExact(call_id) != 122880
    OR uniqExact(tenant_id) != 12
    OR countIf(status = 'failed') != 5343
    OR countIf(isNull(analysis_latency_ms) != (status = 'failed')) != 0,
    'Seed contract failed'
) FROM call_demo.calls;

SELECT throwIf(
    count() != 1195
    OR countIf(status = 'failed') NOT BETWEEN 40 AND 70,
    'Expected demo slice is missing or incorrect'
) FROM call_demo.calls
WHERE tenant_id = 4
    AND received_at >= toDateTime('2026-02-01 00:00:00', 'UTC')
    AND received_at < toDateTime('2026-02-08 00:00:00', 'UTC');

SELECT 'PASS: seed and dashboard slice' AS result;
