namespace iot_provision;

import std;
import .internal.iot_provision_core;

struct ProvisionRegistry {
    count:   i64     = 0,
    serials: i64[16] = [0; 16],
    tokens:  i64[16] = [0; 16],
}

struct ProvisionResult {
    ok:            bool = false,
    rc:            i64  = 0,
    total_devices: i64  = 0,
}

inline fn provision_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_serial_or_token"; }
    if rc == 2 { return "duplicate_device_serial"; }
    return "registry_full";
}

inline fn register_device(reg: ProvisionRegistry&, serial: i64, token: i64) -> ProvisionResult {
    if serial <= 0 || token < 1000 {
        return ProvisionResult { ok: false, rc: 1, total_devices: reg.count };
    }
    if iot_provision_core::has_serial(reg.serials[..], reg.count, serial) {
        return ProvisionResult { ok: false, rc: 2, total_devices: reg.count };
    }
    if reg.count >= 16 {
        return ProvisionResult { ok: false, rc: 3, total_devices: reg.count };
    }
    let ci = reg.count & 15;
    reg.serials[ci] = serial;
    reg.tokens[ci] = token;
    reg.count += 1;
    return ProvisionResult { ok: true, rc: 0, total_devices: reg.count };
}
