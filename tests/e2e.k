import std;
import codec_edn from "..";

fn main() {
    var st = codec_edn::EdnStats { .. };
    assert(codec_edn::parse_form("{:id 1 :tags [\"k\" :pure]}", st) == 0);
    assert(st.collections == 2 && st.keywords == 3 && st.atoms == 5);
    assert(codec_edn::is_valid_edn("{:id 1}"));

    let rc_m = codec_edn::parse_form("{:id [1 2}", st);
    assert(rc_m == 1 && codec_edn::edn_diagnostic(rc_m) == "unmatched_delimiter");
    assert(st.collections == 2);

    var st2 = codec_edn::EdnStats { .. };
    assert(codec_edn::parse_form("[:]", st2) == 3);

    // Unclosed collection, unterminated string & diagnostics
    assert(codec_edn::parse_form("[1", st2) == 1);
    assert(codec_edn::parse_form("\"unterm", st2) == 2);
    assert(codec_edn::edn_diagnostic(2) == "unterminated_string");
    assert(codec_edn::edn_diagnostic(3) == "invalid_token");

    // New APIs: encode_keyword, encode_string, encode_int
    var doc: u8[>..] = [];
    doc.push(123);
    assert(codec_edn::encode_keyword("name", doc));
    doc.push(32);
    codec_edn::encode_string("a\"b", doc);
    doc.push(32);
    assert(codec_edn::encode_keyword("n", doc));
    doc.push(32);
    codec_edn::encode_int(-42, doc);
    doc.push(125);
    assert(codec_edn::parse_form(doc[..], st2) == 0 && st2.collections == 1 && st2.keywords == 2 && st2.atoms == 4);
    assert(!codec_edn::encode_keyword("", doc));
    print("E2E OK");
}
