namespace vision_segmentation_core;

import std;

inline fn in_bounds(r: i64, c: i64, h: i64, w: i64) -> bool {
    return r >= 0 && r < h && c >= 0 && c < w;
}
