import std;
import codec_edn from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for open_i in 3 {
        for close_i in 3 {
            for kw_ok in 2 {
                for str_ok in 2 {
                    var s = str(if open_i == 0 { "[" } else if open_i == 1 { "{" } else { "(" });
                    s.append(if kw_ok == 1 { ":a " } else { ": " });
                    s.append(if str_ok == 1 { "\"x\"" } else { "\"x" });
                    s.append(if close_i == 0 { "]" } else if close_i == 1 { "}" } else { ")" });
                    let expected = open_i == close_i && kw_ok == 1 && str_ok == 1;
                    var st = codec_edn::EdnStats { .. };
                    let rc = codec_edn::parse_form(s[..], st);
                    let actual = rc == 0;
                    let post = if expected {
                        st.collections == 1 && st.keywords == 1 && st.atoms == 2
                    } else {
                        st.collections == 0 && rc != 0
                    };
                    law(idx, expected, actual, post);
                    idx += 1;
                }
            }
        }
    }
}
