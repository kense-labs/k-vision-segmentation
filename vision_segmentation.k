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

fn segmentation_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid binary mask dimensions (1..36 pixels)";
}

fn label_regions(mask: const i64[:], w: i64, h: i64) -> RegionMap {
    if w < 1 || h < 1 || w * h > 36 || mask.len != w * h {
        return RegionMap { ok: false, rc: 1, .. };
    }
    var out = RegionMap { ok: true, rc: 0, .. };
    var q: i64[36] = [0; 36];
    let drs = [-1, 1, 0, 0];
    let dcs = [0, 0, -1, 1];
    var cid: i64 = 0;
    for idx in 0..(w * h) {
        if mask[idx] == 0 || out.labels[idx] != 0 { continue; }
        cid += 1;
        out.labels[idx] = cid;
        var head: i64 = 0;
        var tail: i64 = 0;
        q[tail] = idx;
        tail += 1;
        var area: i64 = 0;
        while head < tail {
            let cur = q[head];
            head += 1;
            area += 1;
            let cr = cur / w;
            let cc = cur % w;
            for k in 0..4 {
                let nr = cr + drs[k];
                let nc = cc + dcs[k];
                if vision_segmentation_core::in_bounds(nr, nc, h, w) {
                    let ni = nr * w + nc;
                    if mask[ni] != 0 && out.labels[ni] == 0 {
                        out.labels[ni] = cid;
                        q[tail] = ni;
                        tail += 1;
                    }
                }
            }
        }
        out.fg_pixels += area;
        if area > out.largest_area { out.largest_area = area; }
    }
    out.regions = cid;
    return out;
}
