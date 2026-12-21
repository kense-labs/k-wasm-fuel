namespace wasm_fuel_core;

import std;

inline fn calc_consumed(prev: i64, cost: i64) -> i64 {
    return prev + cost;
}
