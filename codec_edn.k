namespace codec_edn;

import std;
import .internal.codec_edn_core;

struct EdnStats {
    atoms:       i64 = 0,
    keywords:    i64 = 0,
    collections: i64 = 0,
}

inline fn edn_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unmatched_delimiter"; }
    if rc == 2 { return "unterminated_string"; }
    return "invalid_token";
}

fn parse_form(src: const u8[:], out: EdnStats&) -> i64 {
    var next = EdnStats { .. };
    var stack: u8[32] = [0; 32];
    var depth: i64    = 0;
    var p:     i64    = 0;
    while p < src.len {
        let b = src[p];
        if codec_edn_core::is_ws(b) {
            p += 1;
            continue;
        }
        if b == 91 || b == 123 || b == 40 {
            if depth >= 32 { return 1; }
            stack[(depth) & 31] = if b == 91 { 93 } else if b == 123 { 125 } else { 41 };
            depth += 1;
            next.collections += 1;
            p += 1;
        } else if b == 93 || b == 125 || b == 41 {
            if depth == 0 || stack[depth - 1] != b {
                return 1;
            }
            depth -= 1;
            p += 1;
        } else if b == 34 {
            p += 1;
            while p < src.len && src[p] != 34 {
                if src[p] == 92 && p + 1 < src.len { p += 2; } else { p += 1; }
            }
            if p >= src.len { return 2; }
            p += 1;
            next.atoms += 1;
        } else if b == 58 {
            p += 1;
            let st = p;
            while p < src.len && codec_edn_core::is_sym(src[p]) { p += 1; }
            if p == st { return 3; }
            next.keywords += 1;
            next.atoms += 1;
        } else if codec_edn_core::is_sym(b) {
            while p < src.len && codec_edn_core::is_sym(src[p]) { p += 1; }
            next.atoms += 1;
        } else {
            return 3;
        }
    }
    if depth != 0 || (next.atoms == 0 && next.collections == 0) {
        return 1;
    }
    out = next;
    return 0;
}
