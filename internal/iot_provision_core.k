namespace iot_provision_core;

import std;

fn has_serial(arr: const i64[:], n: i64, serial: i64) -> bool {
    for i in 0..n {
        if arr[i] == serial { return true; }
    }
    return false;
}
