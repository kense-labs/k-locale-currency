import std;
import locale_currency from "..";

fn main() {
    let r = locale_currency::format_money("USD", 12345);
    assert(r.ok && !r.negative && r.major == 123 && r.minor == 45 && r.prefix_symbol);

    let bad = locale_currency::format_money("XXX", 100);
    assert(!bad.ok && bad.rc == 1);
    assert(locale_currency::currency_diagnostic(bad.rc) == "unsupported_currency_code");

    let jpy = locale_currency::format_money("JPY", -500);
    assert(jpy.ok && jpy.negative && jpy.major == 500 && jpy.minor == 0);
    assert(locale_currency::currency_diagnostic(0) == "ok");
    assert(locale_currency::currency_diagnostic(1) == "unsupported_currency_code");
    assert(locale_currency::currency_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
