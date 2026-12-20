import std;
import industry_sparkplug from "..";

fn main() {
    let m = industry_sparkplug::decode_metric(12, 1700000000, 2, false, 880);
    assert(m.ok && m.seq == 12 && m.value == 880);

    let nul = industry_sparkplug::decode_metric(13, 1700000001, 2, true, 0);
    assert(!nul.ok && nul.rc == 3);
    assert(industry_sparkplug::sparkplug_diagnostic(nul.rc) == "null_metric_not_zero");
    print("E2E OK");
}
