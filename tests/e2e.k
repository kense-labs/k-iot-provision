import std;
import iot_provision from "..";

fn main() {
    var reg = iot_provision::ProvisionRegistry { .. };
    let r1 = iot_provision::register_device(reg, 1001, 9001);
    assert(r1.ok && r1.total_devices == 1);

    let dup = iot_provision::register_device(reg, 1001, 9999);
    assert(!dup.ok && dup.rc == 2 && reg.tokens[0] == 9001);
    assert(iot_provision::provision_diagnostic(dup.rc) == "duplicate_device_serial");

    let b1 = iot_provision::register_device(reg, 0, 9001);
    assert(!b1.ok && b1.rc == 1);
    for k in 2..17 {
        let rk = iot_provision::register_device(reg, 1000 + k, 9000 + k);
        assert(rk.ok);
    }
    let full = iot_provision::register_device(reg, 2000, 9999);
    assert(!full.ok && full.rc == 3);
    assert(iot_provision::provision_diagnostic(0) == "ok");
    assert(iot_provision::provision_diagnostic(1) == "invalid_serial_or_token");
    assert(iot_provision::provision_diagnostic(3) == "registry_full");
    print("E2E OK");
}
