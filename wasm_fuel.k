namespace wasm_fuel;

import std;
import .internal.wasm_fuel_core;

struct FuelMeter {
    remaining: i64  = 100,
    consumed:  i64  = 0,
    trapped:   bool = false,
}

struct ChargeResult {
    ok:        bool = false,
    rc:        i64  = 0,
    remaining: i64  = 0,
}

inline fn fuel_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid fuel cost or meter already trapped"; }
    return "out of fuel trap";
}

inline fn charge_fuel(m: FuelMeter&, cost: i64) -> ChargeResult {
    if m.trapped || cost <= 0 || m.remaining < 0 {
        return ChargeResult { ok: false, rc: 1, remaining: m.remaining };
    }
    if cost > m.remaining {
        m.trapped = true;
        return ChargeResult { ok: false, rc: 2, remaining: m.remaining };
    }
    m.remaining -= cost;
    m.consumed = wasm_fuel_core::calc_consumed(m.consumed, cost);
    return ChargeResult { ok: true, rc: 0, remaining: m.remaining };
}
