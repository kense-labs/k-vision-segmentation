namespace vision_segmentation;

import std;
import .internal.vision_segmentation_core;

struct RegionMap {
    ok:           bool    = false,
    rc:           i64     = 0,
    regions:      i64     = 0,
    fg_pixels:    i64     = 0,
    largest_area: i64     = 0,
    labels:       i64[36] = [0; 36],
}

inline fn segmentation_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid binary mask dimensions (1..36 pixels)";
}

inline fn label_regions(mask: const i64[:], w: i64, h: i64) -> RegionMap {
    if w < 1 || h < 1 || w * h > 36 || mask.len != w * h {
        return RegionMap { ok: false, rc: 1, .. };
    }
    var lm:  i64[64] = [0; 64];
    var lbl: i64[64] = [0; 64];
    for idx in 0..mask.len { lm[idx & 63] = mask[idx]; }
    var q: i64[64] = [0; 64];
    let drs = [-1, 1, 0, 0];
    let dcs = [0, 0, -1, 1];
    var cid: i64 = 0;
    var fg:  i64 = 0;
    var lrg: i64 = 0;
    let wh = w * h;
    for idx in 0..wh {
        let ii = idx & 63;
        if lm[ii] == 0 || lbl[ii] != 0 { continue; }
        cid += 1;
        lbl[ii] = cid;
        var head: i64 = 0;
        var tail: i64 = 1;
        q[0] = ii;
        var area: i64 = 0;
        while head < tail {
            let cur = q[head & 63];
            head += 1;
            area += 1;
            let cr = cur / w;
            let cc = cur - cr * w;
            for k in 0..4 {
                let nr = cr + drs[k];
                let nc = cc + dcs[k];
                if vision_segmentation_core::in_bounds(nr, nc, h, w) {
                    let ni = (nr * w + nc) & 63;
                    if lm[ni] != 0 && lbl[ni] == 0 {
                        lbl[ni] = cid;
                        q[tail & 63] = ni;
                        tail += 1;
                    }
                }
            }
        }
        fg += area;
        if area > lrg { lrg = area; }
    }
    var out = RegionMap { ok: true, rc: 0, regions: cid, fg_pixels: fg, largest_area: lrg, .. };
    for idx in 0..out.labels.len {
        if idx < wh { out.labels[idx] = lbl[idx]; }
    }
    out.regions = cid;
    return out;
}
