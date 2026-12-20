import std;
import vision_segmentation from "..";

fn main() {
    let m = [
        1, 1, 0,
        0, 0, 1,
        1, 0, 1,
    ];
    let r = vision_segmentation::label_regions(m[..], 3, 3);
    assert(r.ok && r.regions == 3 && r.fg_pixels == 5 && r.largest_area == 2);

    let bad = vision_segmentation::label_regions(m[..], 0, 3);
    assert(!bad.ok && bad.rc == 1);
    assert(vision_segmentation::segmentation_diagnostic(bad.rc) == "invalid binary mask dimensions (1..36 pixels)");
    print("E2E OK");
}
