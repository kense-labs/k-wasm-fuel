import std;
import wasm_fuel from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let costs = [0, 1, 4, 8, 12];
    for rem_i in 0..4 {
        let rem = rem_i * 4;
        for ci in 0..5 {
            let cost = costs[ci];
            var m = wasm_fuel::FuelMeter { remaining: rem, .. };
            let exp = cost > 0 && cost <= rem;
            let r = wasm_fuel::charge_fuel(m, cost);
            let post = if exp {
                r.rc == 0 && m.remaining == rem - cost && m.consumed == cost && !m.trapped
            } else {
                r.rc > 0 && m.remaining == rem && m.consumed == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
