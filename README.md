# SV535 EAF mount

3D-printable mount that holds an electronic focuser (EAF) on an SVBONY SV535.

![SV535 mount with its insert holes and mounting slots](images/sv535_mount_2.png)

**Status:** the side mounting slots have been tested on a ToupTek EAF.

## How it attaches

The bottom rail mounts to the front of the SV535's Vixen mount with an M6 screw and a hex or square nut. The slot
gives 25 mm of adjustment. The EAF bolts to the two slots in the side plate.

The two holes on top are for attaching a dovetail mount, using M4 screws into the heat-set inserts.

## Files

| File | Use |
|---|---|
| [`mount/sv535_mount_2.stl`](mount/sv535_mount_2.stl) | Ready to slice and print |
| [`mount/sv535_mount_2.scad`](mount/sv535_mount_2.scad) | OpenSCAD source |
| [`mount/sv535_mount_2.sc`](mount/sv535_mount_2.sc) | SolidCraft version |

## Holes and slots

| Feature | Quantity | Size | Hardware |
|---|---|---|---|
| Top holes, for a dovetail mount | 2, spaced 20 mm apart | 5.6 mm diameter | M4 heat-set inserts |
| Side slots, for the EAF | 2, spaced 18 mm apart | 4.5 mm wide, 23 mm of travel | M4 bolts |
| Bottom rail slot, for the Vixen mount | 1 | 6.2 mm wide, 25 mm of travel | M6 screw and a hex or square nut |

- **Check your inserts before printing.** Outside diameters vary by brand, so compare yours with the 5.6 mm holes
  and change both `d=5.6` values in the `.scad` file if needed.
- **Check the insert length too.** The top holes go right through into the ring, and the plastic is about 6 mm deep
  at its thinnest point. A longer insert could stick out and press against the scope.
- The nut sits in a recess in the top of the bottom rail, 10.2 mm wide and 4 mm deep. It takes a hex or square nut that
  measures 10 mm across the flats. A nut thicker than 4 mm will stand slightly proud, which is fine if nothing is in the way.

## Main dimensions

| Dimension | Size |
|---|---|
| Ring inside diameter | 70 mm |
| Ring outside diameter | 80 mm |
| Ring width | 30 mm |
| Side plate thickness | 5 mm |
| Overall size | 115 x 80 x 99.5 mm |

Measure your scope against the 70 mm ring before printing.

The rounded corners and slots in the `.sc` file are flat-faced, because OpenSCAD's `minkowski()` and `hull()` have no
exact SolidCraft equivalent. Its volume and size match the OpenSCAD version.

## Licence

[MIT](LICENSE)
