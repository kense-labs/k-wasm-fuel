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
    let after_trap = wasm_fuel::charge_fuel(m, 1);
    assert(!after_trap.ok && after_trap.rc == 1);
    print("E2E OK");
}
