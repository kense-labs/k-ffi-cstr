import std;
import ffi_cstr from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn count(data: const u8[:]) -> i64 { return data.len; }
fn main() {
    let cb: fn& (const u8[:]) -> i64 = borrow_callable<fn& (const u8[:]) -> i64>(count);
    var k = 0;
    for n in 9 {
        for mask in 1 << n {
            var bytes = str("");
            for i in n { bytes.push(if (mask & (1 << i)) == 0 { 97 } else { 0 }); }
            let want = n > 0 && mask == (1 << (n - 1));
            var out: i64 = -1;
            let rc = ffi_cstr::borrow_string(bytes, cb, out);
            var dest = str("prior"); let cv = ffi_cstr::copy_string(bytes, dest);
            let post = out == (if want { n } else { -1 }) && (if mask == 0 { cv == 0 && dest.len == n + 1 && dest[n] == 0 } else { cv != 0 && dest[..] == "prior" });
            law(k, want, rc == 0, post); k += 1;
        }
    }
}
