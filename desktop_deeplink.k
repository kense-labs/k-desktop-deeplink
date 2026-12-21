namespace desktop_deeplink;

import std;
import .internal.desktop_deeplink_core;

struct RouteResult {
    ok:       bool = false,
    rc:       i64  = 0,
    route_id: i64  = 0,
    path_len: i64  = 0,
}

inline fn deeplink_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported_url_scheme"; }
    if rc == 2 { return "unknown_deeplink_route"; }
    return "unknown_error";
}

// route_id: 1=open, 2=settings, 3=share
inline fn route_url(url: const u8[:]) -> RouteResult {
    if url.len <= 8 || !desktop_deeplink_core::has_kense_scheme(url) {
        return RouteResult { ok: false, rc: 1, .. };
    }
    let rest = url[8..url.len];
    if rest == "open" { return RouteResult { ok: true, rc: 0, route_id: 1, path_len: rest.len }; }
    if rest == "settings" { return RouteResult { ok: true, rc: 0, route_id: 2, path_len: rest.len }; }
    if rest == "share" { return RouteResult { ok: true, rc: 0, route_id: 3, path_len: rest.len }; }
    return RouteResult { ok: false, rc: 2, .. };
}
