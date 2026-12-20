import std;
import industry_sparkplug from "..";

fn main() {
    let m = industry_sparkplug::decode_metric(12, 1700000000, 2, false, 880);
    assert(m.ok && m.seq == 12 && m.value == 880);

    let nul = industry_sparkplug::decode_metric(13, 1700000001, 2, true, 0);
    assert(!nul.ok && nul.rc == 3);
    assert(industry_sparkplug::sparkplug_diagnostic(nul.rc) == "null_metric_not_zero");

    let b1 = industry_sparkplug::decode_metric(-1, 1700000000, 2, false, 0);
    assert(!b1.ok && b1.rc == 1);
    let b2 = industry_sparkplug::decode_metric(1, 1700000000, 99, false, 0);
    assert(!b2.ok && b2.rc == 2);
    assert(industry_sparkplug::sparkplug_diagnostic(0) == "ok");
    assert(industry_sparkplug::sparkplug_diagnostic(1) == "invalid_seq_or_timestamp");
    assert(industry_sparkplug::sparkplug_diagnostic(2) == "unsupported_metric_datatype");
    print("E2E OK");
}
