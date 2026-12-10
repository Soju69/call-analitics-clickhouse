CREATE DATABASE IF NOT EXISTS call_demo;

CREATE TABLE IF NOT EXISTS call_demo.calls
(
    call_id UInt64,
    tenant_id UInt16,
    received_at DateTime('UTC'),
    source LowCardinality(String),
    status Enum8('processed' = 1, 'failed' = 2),
    duration_s UInt16,
    analysis_latency_ms Nullable(UInt32)
)
ENGINE = MergeTree
PARTITION BY toYYYYMM(received_at)
ORDER BY (tenant_id, received_at, call_id);
