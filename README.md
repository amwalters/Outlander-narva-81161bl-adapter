# Mitsubishi Outlander — Narva 81161BL Adapter

A 3D-printable replacement mounting plate for fitting a **Narva 81161BL twin surface-mount housing** to the factory opening in a **2023 Mitsubishi Outlander PHEV**.

The adapter replaces the original plate and uses two rigid hooks and two flexible clips to engage the vehicle trim. The housing mounts directly to the adapter with a pair of screw holes, without an intermediate backing plate.

**Status:** successfully printed and fitted by the author. Fit on other model years or trim variants has not been confirmed.

![CAD render showing the locating skirt, rigid hooks, flexible clips and mounting holes](images/adapter.png)

*Vehicle-facing side of the adapter, rendered from the OpenSCAD source with `rotate_mount = true`. The Narva housing is not shown.*

## Files

| File | Purpose |
| --- | --- |
| [Outlander_Narva_v4.scad](Outlander_Narva_v4.scad) | Parametric OpenSCAD source; edit dimensions and export a fresh mesh here. |
| [Outlander_Narva_v5.3mf](Outlander_Narva_v5.3mf) | Included 3MF file. Check its geometry, orientation and any slicer settings before printing on your machine. |

## Generate a model

1. Open `Outlander_Narva_v4.scad` in [OpenSCAD](https://openscad.org/).
2. Choose the mode and mounting orientation at the top of the file.
3. Render with **F6**, then export as STL.
4. Open the STL in your slicer and set the print orientation and material profile.

```scad
mode = "adapter";
rotate_mount = true;
```

### Mounting orientation

`rotate_mount` changes the centre opening and screw holes together. The plate outline, locating skirt, hooks and clips stay in place.

| Setting | Adapter opening, X × Y | Screw-hole centres |
| --- | --- | --- |
| `false` or `0` | 44 × 30 mm | Along Y: (0, −20) and (0, +20) mm |
| `true` or `1` — default | 30 × 44 mm | Along X: (−20, 0) and (+20, 0) mm |

Use lowercase `true` and `false` in OpenSCAD.

### Fit-check mode

```scad
mode = "fit_frame";
```

This retains the locating skirt, hooks and clips, enlarges the centre opening and omits the screw holes. It can be used for checking engagement with the vehicle trim before printing the full adapter. Its opening is 46 × 51 mm with `rotate_mount = false`, or 51 × 46 mm with `true`.

## Dimensions and adjustments

All dimensions are in millimetres. X is plate width, Y is plate height, and +Z extends into the vehicle cavity from the housing face at Z = 0.

| Parameter | Default | Controls |
| --- | --- | --- |
| `plate_w`, `plate_h` | 66, 71 | Plate width and height |
| `face_thickness` | 2.4 | Front face thickness |
| `edge_depth` | 5 | Total plate/skirt depth, excluding retainers |
| `corner_r` | 10 | Outer corner radius |
| `skirt_wall` | 1.8 | Locating skirt dimension used to size the inner boundary |
| `hole_pitch`, `hole_d` | 40, 3.2 | Screw-hole centre spacing and diameter |
| `hook_x`, `hook_spacing` | −30, 28 | Hook X position and spacing along Y |
| `clip_x`, `clip_spacing` | 27, 35 | Flexible clip X position and spacing along Y |
| `clip_thickness`, `clip_height` | 1.4, 10 | Flexible clip stem thickness and total height |
| `clip_barb_reach` | 2.5 | Outward projection of the clip barb |

The source also exposes hook-tip and reinforcing-rib dimensions. The skirt uses equal inner and outer corner radii, so its corner thickness differs from the straight sections.

The default **3.2 mm holes are not sized for M4 well nuts**. Adjust `hole_d` to suit the actual fasteners or inserts you intend to use.

## Printing

**PETG** is the material used for this project. Earlier PLA clips snapped during development.

Rotate the model **90° about the X-axis in the slicer**, then place it on the bed. This puts the clip profiles in the layer plane rather than building their length vertically across layers. The slicer rotation is separate from `rotate_mount`, which only changes the housing mounting orientation.

Suggested starting settings for a **0.4 mm nozzle**:

| Setting | Starting point |
| --- | --- |
| Layer height | 0.20 mm |
| Wall loops | 5 |
| Infill | 35% gyroid |
| Top/bottom shells | 5 layers each |
| Brim | 6–8 mm |
| Wall speed | 35–50 mm/s |
| Maximum volumetric flow | 8–10 mm³/s |

These are starting recommendations, not a record of a fully validated slicer profile. Use a temperature and cooling profile appropriate to your PETG and printer. [Prusa's PETG guide](https://help.prusa3d.com/article/petg_2059) discusses the balance between cooling, detail and layer bonding.

Check the sliced preview around the clip roots, barbs and ribs. The thin features should have continuous extrusion paths; 100% infill adds little where the walls already fill the section. Inspect unsupported overhangs and add supports where needed for the chosen orientation. Remove supports carefully around the flexible clips.

## Fitting

Engage the rigid hooks first, then gently press the flexible-clip side into place. If substantial force is needed, check clearances and clip engagement before pressing harder. Select screw lengths and fastening hardware to suit the housing and available rear clearance.

This project provides the mechanical adapter only; it does not change the vehicle's electrical wiring or power rating.
