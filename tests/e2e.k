import std;
import ffi_cstr from "..";
fn length(s: const u8[:]) -> i64 { assert(s.len > 0 && s[s.len - 1] == 0); return s.len - 1; }
fn main() {
    let reader: fn& (const u8[:]) -> i64 = borrow_callable<fn& (const u8[:]) -> i64>(length);
    var size: i64 = -1;
    assert(ffi_cstr::borrow_string("字节\0", reader, size) == 0 && size == 6);
    var copy = str(""); assert(ffi_cstr::copy_string("x", copy) == 0 && copy[..] == "x\0");
    assert(ffi_cstr::borrow_string("", reader, size) == 1 && size == 6);
    assert(ffi_cstr::borrow_string("hi", reader, size) == 2 && size == 6);
    let err = ffi_cstr::borrow_string("ab\0cd\0", reader, size);
    assert(ffi_cstr::cstr_diagnostic(err) == "embedded NUL" && size == 6);
    assert(ffi_cstr::copy_string("ab\0", copy) != 0 && copy[..] == "x\0");
    assert(ffi_cstr::borrow_string(copy, reader, size) == 0 && size == 1);
    assert(ffi_cstr::borrow_string("\0", reader, size) == 0 && size == 0);
    print("E2E OK");
}
