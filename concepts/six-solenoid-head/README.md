# Six-solenoid head

A head that embosses a whole braille cell in one strike. Version 004 is a bench prototype: the head stands on the desk, and you slide a strip of cardstock through it by hand. Nobody has built it yet.

![The head striking the letter d (dots 1, 4 and 5)](cad/six_head_004.png)

How it works:
1. Six solenoids hang in a ring, spring end up.
2. When one fires, its plunger pulls the outer end of a lever down.
3. The lever pivots on a steel dowel, so its inner end lifts a steel pin up through the paper into the die.
4. The pin slides in a 15 mm guide hole, so it can only go straight up. The lever's tip under it has a rounded top, so it pushes straight up at every angle. The contact rolls a fraction of a millimetre across the pin's flat end.
5. The die has shallow rounded cups, 0.6 mm deep, not holes. The paper stretches into the cup, with no sharp edge to cut it.
6. The lever stops against the underside of the pin guide. That stop, not the solenoid, sets how high the pin goes, so there is nothing to adjust.

![Cut through the middle: dot 5 fired, dot 2 at rest](cad/six_head_004_section.png)

| Number | Value |
| --- | --- |
| Pins | 1.5 x 16 mm steel dowels, 2.5 mm apart, 2 columns of 3 |
| Lever arms | 32 mm to the solenoid, 16 mm to the pin: the pin gets about twice the solenoid's force |
| Strokes | Plunger 7 mm (as on the test rig), pin 3.5 mm |
| Pin tip at full stroke | 1.0 mm above the table, 0.4 mm past the die face, 0.2 mm short of the cup's floor |
| Paper strip | Up to 31 mm wide, between the bridge's posts |
| Size | About 125 mm across, 100 mm tall |

## Print

Three plates, PLA, sliced for the Core One with 4 walls, 5 top and bottom layers and 25 % gyroid.

| Plate | What's on it | Filament and time |
| --- | --- | --- |
| `print/v004_head_frame_coreone` | Deck with the pivot towers, and the stand the solenoids screw onto | 40 g, 2 h 11 min |
| `print/v004_head_parts_coreone` | Table, bridge, 3 caps, 6 levers, 2 collars | 36 g, 1 h 49 min |
| `print/v004_head_dies_coreone` | 3 dies, at 0.1 mm layers so the cups come out smooth | 2.5 g, 15 min |

The frame prints once. Parts you may want to change are on the parts plate:
- **Caps** hold the pins. Their guide holes are 1.5, 1.55 and 1.6 mm (0, 1 and 2 grooves on the end). Keep the one the pins slide in without wobbling.
- **Dies** have cups 2.0, 2.1 and 2.2 mm wide at the face (1, 2 and 3 grooves). Start with 2.1.

## Hardware

For the first build, two solenoids on dots 1 and 4. Each extra solenoid needs one more of everything in the second group.

| Part | For the whole head | Each solenoid |
| --- | --- | --- |
| JF-0826B solenoid, 12 V |  | 1 |
| 1.5 x 16 mm dowel pin |  | 3: the pin, the pivot, the link |
| M3 x 6 socket head screw |  | 2: solenoid to stand |
| M3 x 8 socket head screw | 3: deck to stand | 1: collar clamp |
| M3 x 16 socket head screw | 2: die |  |
| M3 x 20 socket head screw | 2: bridge |  |
| M3 nut | 7 | 1 |

## Build

1. Push in the nuts: three in the pockets under the stand's ring, two in the slots in the deck's pillars, and two in the die's pockets.
2. Screw a solenoid onto stand plate 1 and plate 4, spring end up, with two M3 x 6 from inside the stand. Each plate has holes for both diagonals; use the two that line up.
3. Set the deck on the stand with the numbers on the deck's towers over the matching plates. Fix it with three M3 x 8.
4. For each lever: press a dowel through one collar arm, the hole at the lever's outer end and the other arm. Slide a second dowel into the lever's other hole, the pivot, nearer the narrow end.
5. Lower the lever into its towers: the middle dowel drops into the slots, and the collar slides down over the plunger. Push the collar down until the plunger's end stops on the collar's floor, then tighten its M3 x 8 clamp screw into its nut.
6. Find the cap that fits the pins. Set it on the pillars, block down. Drop a pin, rounded end up, into guide holes 1 and 4.
7. Lay the table over the cap. Set the bridge on top and screw it down with two M3 x 20 into the pillar nuts.
8. Put the die under the bridge's beam and start two M3 x 16 from the top, loose. Press both collars down so the pins go up into the die, then tighten the screws.
9. Wire solenoid 1 to the test rig's GPIO 4 channel and solenoid 4 to GPIO 13, and flash the rig's firmware.

## First test

Slide a strip of 65 lb cardstock under the bridge. Type `f 25 1` for an "a" (dot 1), and `f 25 12` for a "c" (dots 1 and 4). Move the strip one mark (6 mm) between letters.

## Files

| File | What it is |
| --- | --- |
| `cad/six_head_004.scad` | The model. `PART` picks a part or a print plate; `FIRED` picks which pins are up. |
| `print/head_frame.stl`, `print/head_parts.stl`, `print/head_dies.stl` | The three plates, in print position |
| `cad/iterations/` | Earlier versions. 003 had flat lever tips that pushed the pins at a slant, and straight through-hole dies that would cut the paper. |
| `viewer/index.html` | An animation of the earlier concept, version 002 |

We checked every lever, pin, collar and plunger through its full swing in the model. Nothing collides.

## Not tested yet

- The plunger's spring end: we sized the collar from the seller's drawing, not from our solenoids. Its clamp grips plungers from about 7.0 to 7.6 mm.
- Whether each pin's steel foot dents the rounded plastic tip under it. The contact is a thin line, so the plastic there takes a lot of pressure.
- How far a lever can drift sideways in its towers: up to about 0.4 mm at the pin, on a 1.8 mm wide nose.
- How cleanly the printed cups come out at 0.1 mm layers, and whether they last. Compare an early dot with one after a few hundred.
- The rounded end of our pins. The model assumes a full half-sphere 1.5 mm across.
- The cap sets the dot height. A taller or shorter dot needs another cap.
