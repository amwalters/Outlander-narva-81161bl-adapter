// Outlander power adapter — millimetres; provisional fit prototype.
// Final axes: plate width X, height Y, housing face z=0, cavity +Z.
// Hooks are on the left (-X); flexible clips are on the right (+X).
mode = "adapter"; // "adapter" or "fit_frame"
rotate_mount = true; // true/1: turn opening and screw holes 90 degrees; false/0: original
$fn = 64;

// Plate and locating skirt share the same outside boundary.
plate_w = 66;
plate_h = 71;
corner_r = 10;
face_thickness = 2.4;
edge_depth = 5; // Total depth, including face
skirt_wall = 1.8;
join_overlap = 0.1;

// Opening dimensions; swap width and height when the mount is turned.
opening_size = mode == "fit_frame" ? [46, 51] : [44, 30];
opening = rotate_mount ? [opening_size[1], opening_size[0]] : opening_size;
opening_r = 4;

// Centred screw pair: along Y normally, along X when rotate_mount is enabled.
hole_pitch = 40;
hole_d = 3.2;

// Retainer positions in the final XY orientation
hook_x = -30;
hook_spacing = 28; // Centre-to-centre along Y
clip_x = 27;
clip_spacing = 35;
retainer_width = 8; // Along Y

// Flexible clips
clip_thickness = 1.4;
clip_height = 10;
clip_barb_reach = 2.5;
clip_head_height = 7;

// Rigid hooks
hook_thickness = 2.4;
hook_reach = 6;
hook_underside_z = 8; // Measured from housing face z=0
hook_fillet_r = 0.7;
hook_tip_start = 3.5; // Outward distance from stem's outer face
hook_tip_drop = 0.4; // Tip starts below top of horizontal overhang
hook_tip_length = 3;
hook_tip_width = 4.1;
hook_tip_angle = 45;

// Two inward-facing triangular ribs per retainer
rib_height = 6;
rib_depth = 4;
rib_width = 1;
rib_inset = 1;

// Two outward-facing rectangular ribs per hook
outer_rib_width = 1;
outer_rib_depth = 1.5;
outer_rib_inset = 2;

base_z = face_thickness - join_overlap;
hook_toe_z = hook_underside_z - base_z;

module rounded_rectangle(w, h, r) {
    offset(r = r)
        square([w - 2*r, h - 2*r], center = true);
}

module plate() {
    linear_extrude(height = face_thickness)
        difference() {
            rounded_rectangle(plate_w, plate_h, corner_r);
            rounded_rectangle(opening[0], opening[1], opening_r);
        }

    translate([0, 0, base_z])
        linear_extrude(height = edge_depth - base_z)
            difference() {
                rounded_rectangle(plate_w, plate_h, corner_r);
                // The existing skirt uses the same inner and outer radius.
                rounded_rectangle(plate_w - 2*skirt_wall, plate_h - 2*skirt_wall, corner_r);
            }
}

// Profiles use [outward distance, height above the retainer base]. This one rotation puts the 2D
// profile into XZ and extrudes it across Y; it does not reposition parts.
module profile_prism(width) {
    rotate([90, 0, 0])
        linear_extrude(height = width, center = true)
            children();
}

module back_ribs(stem_thickness) {
    for (side = [-1, 1])
        translate([0, side * (retainer_width/2 - rib_inset - rib_width/2), 0])
            profile_prism(rib_width)
                polygon([
                    [-stem_thickness + join_overlap, 0],
                    [-stem_thickness - rib_depth, 0],
                    [-stem_thickness + join_overlap, rib_height]
                ]);
}

module clip() {
    profile_prism(retainer_width)
        polygon([
            [-clip_thickness, 0],
            [0, 0],
            [0, clip_height - clip_head_height],
            [clip_barb_reach, clip_height - clip_head_height/2],
            [-clip_thickness, clip_height]
        ]);
    back_ribs(clip_thickness);
}

module hook() {
    translate([-hook_thickness, -retainer_width/2, 0])
        cube([hook_thickness, retainer_width, hook_toe_z + hook_thickness]);

    profile_prism(retainer_width)
        offset(r = hook_fillet_r)
            offset(r = -hook_fillet_r)
                union() {
                    translate([-hook_thickness, hook_toe_z])
                        square([hook_thickness + hook_reach, hook_thickness]);
                    // This angle defines the hook's sloping tip.
                    translate([hook_tip_start, hook_toe_z + hook_thickness - hook_tip_drop])
                        rotate(-hook_tip_angle)
                            square([hook_tip_length, hook_tip_width]);
                }

    for (side = [-1, 1])
        translate([
            -join_overlap,
            side * (retainer_width/2 - outer_rib_inset - outer_rib_width/2) - outer_rib_width/2,
            0
        ])
            cube([
                outer_rib_depth + join_overlap,
                outer_rib_width,
                hook_toe_z + join_overlap
            ]);
    back_ribs(hook_thickness);
}

// Assembly: parts are placed directly at their final coordinates.
difference() {
    union() {
        plate();
        for (side = [-1, 1]) {
            translate([hook_x, side * hook_spacing/2, base_z])
                mirror([1, 0, 0]) hook();
            translate([clip_x, side * clip_spacing/2, base_z])
                clip();
        }
    }
    if (mode == "adapter")
        for (side = [-1, 1])
            translate([
                rotate_mount ? side * hole_pitch/2 : 0,
                rotate_mount ? 0 : side * hole_pitch/2,
                -join_overlap
            ])
                cylinder(h = edge_depth + 2*join_overlap, d = hole_d);
}
