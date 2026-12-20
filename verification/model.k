import std;
import iot_provision from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let sers: const i64[4] = [0, 100, 200, 300];
    let toks: const i64[4] = [500, 1000, 2000, 9999];
    for si in 0..4 {
        for ti in 0..4 {
            var reg = iot_provision::ProvisionRegistry { .. };
            iot_provision::register_device(reg, 100, 8888);
            let exp = sers[si] > 0 && sers[si] != 100 && toks[ti] >= 1000;
            let r = iot_provision::register_device(reg, sers[si], toks[ti]);
            let post = if exp { r.rc == 0 && reg.count == 2 } else { r.rc > 0 && reg.count == 1 && reg.tokens[0] == 8888 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
