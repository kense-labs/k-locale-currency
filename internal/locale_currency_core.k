namespace locale_currency_core;

inline fn currency_scale(code: const u8[:]) -> i64 {
    if code == "JPY" { return 1; }
    if code == "USD" || code == "CNY" || code == "EUR" { return 100; }
    return 0;
}

inline fn symbol_prefix(code: const u8[:]) -> bool {
    return code != "EUR";
}
