namespace desktop_deeplink_core;

inline fn has_kense_scheme(url: const u8[:]) -> bool {
    let p: const u8[:] = "kense://";
    if url.len <= p.len { return false; }
    for i in 0..p.len {
        if url[i] != p[i] { return false; }
    }
    return true;
}
