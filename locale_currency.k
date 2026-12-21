namespace locale_currency;

import std;
import .internal.locale_currency_core;

struct MoneyView {
    ok:            bool = false,
    rc:            i64  = 0,
    negative:      bool = false,
    major:         i64  = 0,
    minor:         i64  = 0,
    prefix_symbol: bool = true,
}

inline fn currency_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported_currency_code"; }
    return "unknown_error";
}

inline fn format_money(code: const u8[:], minor_units: i64) -> MoneyView {
    let scale = locale_currency_core::currency_scale(code);
    if scale == 0 {
        return MoneyView { ok: false, rc: 1, .. };
    }
    let neg = minor_units < 0;
    let abs_u = if neg { -minor_units } else { minor_units };
    return MoneyView {
        ok:            true,
        rc:            0,
        negative:      neg,
        major:         abs_u / scale,
        minor:         abs_u % scale,
        prefix_symbol: locale_currency_core::symbol_prefix(code),
    };
}
