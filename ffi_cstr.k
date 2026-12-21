namespace ffi_cstr;
import std;
inline fn cstr_diagnostic(code: i64) -> const u8[:] {
    let names = ["ok", "missing buffer", "unterminated", "embedded NUL", "too long"];
    if code < 0 || code >= names.len { return "unknown"; } return names[code];
}
inline fn borrow_string(data: const u8[:], reader: fn& (const u8[:]) -> i64, out: i64&) -> i64 {
    if data.len == 0 { return 1; }
    if data.len > 65536 { return 4; }
    if data[data.len - 1] != 0 { return 2; }
    if contains(data[..data.len - 1], 0) { return 3; }
    out = reader(data); return 0;
}
inline fn copy_string(bytes: const u8[:], out: u8[>..]&) -> i64 {
    if bytes.len > 65535 { return 4; } if contains(bytes, 0) { return 3; }
    out.clear(); out.append(bytes); out.push(0); return 0;
}
