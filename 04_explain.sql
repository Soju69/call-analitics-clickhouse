EXPLAIN indexes = 1
SELECT count()
FROM call_demo.calls
WHERE tenant_id = 4
    AND received_at >= toDateTime('2026-02-01 00:00:00', 'UTC')
    AND received_at < toDateTime('2026-02-08 00:00:00', 'UTC');
