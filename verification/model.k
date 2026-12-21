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
    var doc: u8[>..] = [];
    doc.push(123);
    let k1 = codec_edn::encode_keyword("name", doc);
    doc.push(32);
    codec_edn::encode_string("a\"b", doc);
    doc.push(32);
    let k2 = codec_edn::encode_keyword("n", doc);
    doc.push(32);
    codec_edn::encode_int(-42, doc);
    doc.push(125);
    var st = codec_edn::EdnStats { .. };
    let rc = codec_edn::parse_form(doc[..], st);
    law(idx, true, k1 && k2 && rc == 0 && codec_edn::is_valid_edn(doc[..]), st.collections == 1 && st.keywords == 2 && st.atoms == 4);
}
