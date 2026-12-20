import std;
import iot_provision from "..";

fn main() {
    var reg = iot_provision::ProvisionRegistry { .. };
    let r1 = iot_provision::register_device(reg, 1001, 9001);
    assert(r1.ok && r1.total_devices == 1);

    let dup = iot_provision::register_device(reg, 1001, 9999);
    assert(!dup.ok && dup.rc == 2 && reg.tokens[0] == 9001);
    assert(iot_provision::provision_diagnostic(dup.rc) == "duplicate_device_serial");
    print("E2E OK");
}
