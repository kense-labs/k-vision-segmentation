import std;
import vision_segmentation from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ws = [0, 2, 6];
    for wi in 0..3 {
        let w = ws[wi];
        for fg in 0..2 {
            let ww = if w < 1 { 1 } else { w };
            var m: i64[>..] = [];
            for i in 0..(ww * ww) { m.push(fg); }
            let res = vision_segmentation::label_regions(m[..], w, w);
            let expected = w >= 1 && w * w <= 36;
            let post = if expected {
                res.rc == 0 && res.regions == fg && res.fg_pixels == (if fg == 1 { w * w } else { 0 })
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
