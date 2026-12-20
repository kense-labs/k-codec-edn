import std;
import codec_edn from "..";

fn main() {
    var st = codec_edn::EdnStats { .. };
    assert(codec_edn::parse_form("{:id 1 :tags [\"k\" :pure]}", st) == 0);
    assert(st.collections == 2 && st.keywords == 3 && st.atoms == 5);

    let rc_m = codec_edn::parse_form("{:id [1 2}", st);
    assert(rc_m == 1 && codec_edn::edn_diagnostic(rc_m) == "unmatched_delimiter");
    assert(st.collections == 2);

    var st2 = codec_edn::EdnStats { .. };
    assert(codec_edn::parse_form("[:]", st2) == 3);
    print("E2E OK");
}
