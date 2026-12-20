import std;
import desktop_deeplink from "..";

fn main() {
    let r = desktop_deeplink::route_url("kense://settings");
    assert(r.ok && r.route_id == 2 && r.path_len == 8);

    let bad = desktop_deeplink::route_url("http://open");
    assert(!bad.ok && bad.rc == 1);
    assert(desktop_deeplink::deeplink_diagnostic(bad.rc) == "unsupported_url_scheme");

    let unk = desktop_deeplink::route_url("kense://nope");
    assert(!unk.ok && unk.rc == 2);
    assert(desktop_deeplink::deeplink_diagnostic(0) == "ok");
    assert(desktop_deeplink::deeplink_diagnostic(1) == "unsupported_url_scheme");
    assert(desktop_deeplink::deeplink_diagnostic(2) == "unknown_deeplink_route");
    assert(desktop_deeplink::deeplink_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
