-- Dashboard slice: call volume, errors and p95 analysis latency (seconds).
-- NULL latency on failed calls is excluded from p95.
SELECT
    toDate(received_at) AS day,
    source,
    count() AS total_calls,
    countIf(status = 'failed') AS failed_calls,
    round(100.0 * failed_calls / total_calls, 2) AS failure_pct,
    round(quantileTDigest(0.95)(analysis_latency_ms) / 1000, 1) AS p95_analysis_s
FROM call_demo.calls
WHERE tenant_id = 4
    AND received_at >= toDateTime('2026-02-01 00:00:00', 'UTC')
    AND received_at < toDateTime('2026-02-08 00:00:00', 'UTC')
GROUP BY day, source
ORDER BY day, source;
