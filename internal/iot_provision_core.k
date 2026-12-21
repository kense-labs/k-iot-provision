namespace iot_provision_core;

import std;

inline fn has_serial(arr: const i64[:], n: i64, serial: i64) -> bool {
    let lim = if n < arr.len { n } else { arr.len };
    for i in 0..lim {
        if arr[i] == serial { return true; }
    }
    return false;
}
