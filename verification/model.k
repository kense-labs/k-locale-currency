import std;
import locale_currency from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for c_i in 0..6 {
        for u_i in 0..4 {
            let code: const u8[:] = if c_i == 0 { "" } else if c_i == 1 { "USD" } else if c_i == 2 { "CNY" } else if c_i == 3 { "EUR" } else if c_i == 4 { "JPY" } else { "BTC" };
            let u = if u_i == 0 { -250 } else if u_i == 1 { 0 } else if u_i == 2 { 99 } else { 1234 };
            let exp = c_i >= 1 && c_i <= 4;
            let sc = if c_i == 4 { 1 } else { 100 };
            let au = if u < 0 { -u } else { u };
            let r = locale_currency::format_money(code, u);
            let post = if exp {
                r.rc == 0 && r.negative == (u < 0) && r.major == au / sc && r.minor == au % sc && r.prefix_symbol == (c_i != 3)
            } else {
                r.rc == 1 && r.major == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
