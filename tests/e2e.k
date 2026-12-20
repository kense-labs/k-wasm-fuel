import std;
import wasm_fuel from "..";

fn main() {
    var m = wasm_fuel::FuelMeter { remaining: 20, .. };
    let r1 = wasm_fuel::charge_fuel(m, 12);
    let r2 = wasm_fuel::charge_fuel(m, 8);
    assert(r1.ok && r2.ok && m.remaining == 0 && m.consumed == 20 && !m.trapped);

    let oom = wasm_fuel::charge_fuel(m, 1);
    assert(!oom.ok && oom.rc == 2 && m.trapped);
    assert(wasm_fuel::fuel_diagnostic(oom.rc) == "out of fuel trap");
    print("E2E OK");
}
