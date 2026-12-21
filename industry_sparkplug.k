namespace industry_sparkplug;

import std;
import .internal.industry_sparkplug_core;

struct SparkplugMetric {
    ok:           bool = false,
    rc:           i64  = 0,
    seq:          i64  = 0,
    timestamp_ms: i64  = 0,
    dtype:        i64  = 0,
    value:        i64  = 0,
}

inline fn sparkplug_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_seq_or_timestamp"; }
    if rc == 2 { return "unsupported_metric_datatype"; }
    return "null_metric_not_zero";
}

inline fn decode_metric(seq: i64, ts_ms: i64, dtype: i64, is_null: bool, raw_val: i64) -> SparkplugMetric {
    if seq < 0 || seq > 255 || ts_ms <= 0 {
        return SparkplugMetric { ok: false, rc: 1, .. };
    }
    if !industry_sparkplug_core::valid_dtype(dtype) {
        return SparkplugMetric { ok: false, rc: 2, .. };
    }
    if is_null {
        return SparkplugMetric { ok: false, rc: 3, seq: seq, timestamp_ms: ts_ms, dtype: dtype, value: -1 };
    }
    return SparkplugMetric { ok: true, rc: 0, seq: seq, timestamp_ms: ts_ms, dtype: dtype, value: raw_val };
}
