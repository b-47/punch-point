# Test plan for the punch test rig

Run the tests in order; each uses the settings found by the one before. Log every result in a copy of [`test-log.csv`](test-log.csv).

## Before each session

1. Note the date, tester, solenoid, guide, die and die clip.
2. Check the table screw, back screws, die nuts and clamp screw are tight.
3. Unplug the 12 V adapter whenever your fingers are near the pin or die.

## Judging a dot

- **Height:** zero the calipers on flat paper beside the dot, then close them gently over it. Average 3 dots. Target: about 0.5 mm.
- **Feel:** 1 = can't feel it, 3 = readable, 5 = as crisp as a Perkins brailler. A braille reader's rating counts most.
- **Damage:** torn or cracked, yes or no.
- **Photo:** each strip next to a ruler.

## The tests

### 1. First dot

1. Use 65 lb cardstock, with the die set as in build step 9.
2. Fire `f 25`. No dot: raise the pin a quarter turn of the jack knob and fire on fresh paper.
3. Stop at the first full, round, untorn dot. Log the jack turns from the middle.

### 2. Pulse length

1. Type `w 5 40 5`. Each press of BOOT fires the next length, 5 to 40 ms.
2. After each press, slide the paper to the next 6 mm tick mark.
3. The shortest pulse that gives a full dot is the working pulse.

### 3. Paper types

Repeat tests 1 and 2 on 20 lb copy paper, 65 lb cardstock, 80 lb braille paper and 100 lb cardstock. Addison offered samples of the last two; ask him before this test.

### 4. Speed

1. Type `r 20 <working pulse> 500`, pulling the paper along so each strike lands on fresh paper.
2. Count missed dots. Repeat with gaps of 300, 200, 150 and 100 ms.
3. The shortest gap with no misses gives dots per second: 1000 divided by the gap.
4. For the six-solenoid head: repeat the shortest gap with the clamp screw loosened two turns, so the pin stands loose. Count misses, then retighten.

### 5. Heat

Run `r 200 <working pulse> <shortest gap>`, then measure the coil with a thermometer without touching it. Slow down if it's over 50 °C; PLA softens at about 55 °C.

### 6. Wear

1. Fire 500 strikes at the working pulse.
2. Compare the heights of dot 1 and dot 500.
3. Check the pin tip, the die, the frame and the coupler for wear or cracks. The paper should still slide under the die with the same light drag.
4. Check the coupler still only rocks slightly on the push rod, and the rubber washer is whole.

### 7. Reading test

Emboss a short word, using the tick marks for columns and cells and the shims for rows. Ask Addison or another braille reader to read and rate it.

### 8. Second solenoid

Repeat test 2 with solenoid 2.

## Tests for the three-punch machine

These answer the open questions in the [six-punch plan](../six-punch-plan.md). Run them after tests 1 to 5.

### 9. Groove die

1. File a groove straight across the head of a spare die screw, through the middle of the socket. Make it 2.5 mm wide and about 1 mm deep. Smooth the edges with fine sandpaper.
2. Fit it in place of the die screw, with the groove running left to right, along the tick marks. Set it as in build step 9.
3. On one strip of 65 lb cardstock, fire 5 dots at the working pulse. Then refit the socket head die and fire 5 more.
4. Measure each dot's length along the groove and its width across it. Photo the strip next to a ruler.

### 10. Two at once

1. Wire solenoid 2 on GPIO 13, as in build step 11. Tape it to the bench, plunger free.
2. Put a multimeter on DC volts across the capacitor. Use its min hold if it has one.
3. Fire `f <working pulse> 12`: both solenoids together. Log the lowest voltage, and compare the dot with one fired alone.
4. Run `r 20 <working pulse> <shortest gap> 12`. Count missed or weak dots.

### 11. 12 V solenoid on 24 V

The Ender-3 V3's supply gives 24 V. Switched on half the time, the solenoid sees 12 V on average.

Before you start:
- Check the supply's sticker says 24 V, and measure its output: 23.5 to 24.5 V.
- Leave the supply inside the printer or its metal case, and power it with the printer's own cord and switch. Take 24 V from its output terminals. Don't open it.
- Fit an IRLZ44N in solenoid 1's circuit. The IRLB8721 is rated 30 V, too close to 24 V.
- The capacitor must be rated 35 V or more. Take a 25 V one out.

Then:
1. With the 12 V adapter still connected, type `p 50`. Check it prints `drive: 50 %`. The setting stays after a reset.
2. Unplug the 12 V adapter and connect the 24 V supply in its place.
3. Fire 5 dots at the working pulse. Compare them with the 12 V dots from test 2.
4. Type `p 50 5`: each pulse starts with 5 ms at full 24 V. Fire 5 more dots and compare. Try `p 50 10` on 100 lb cardstock.
5. Run `r 200 <working pulse> <shortest gap>`, then measure the coil as in test 5.
6. Unplug, then feel the MOSFET and the diode. Warm is fine. Too hot to hold means they waste too much at each switch.
7. Type `p 100` before you go back to the 12 V adapter.

## What the results decide

| Result | Then |
| --- | --- |
| Full dots in 65 lb cardstock at 12 V | The solenoid and 12 V plan stand. |
| No full dot even at 100 ms | More force: a 24 V solenoid, a lever, or a bigger solenoid. |
| Paper tears first | Smoother pin end, wider die, or thinner paper. |
| 5 or more dots per second | One pin may be enough: design A. |
| Under 3 dots per second | Six pins look better: design B. |
| Dot height drops over 500 strikes | Something is loose, or the frame needs to be stiffer. |
| A loose pin misses dots | The six-solenoid head needs a spring or clamp on each pin. |
| Groove dots no longer than 0.3 mm over their width (test 9) | A fixed groove bar above the paper. |
| Groove dots stretched along the groove | A die carriage above the paper. |
| Two at once drops the supply under 10.5 V, or weakens dots (test 10) | Fire in smaller groups, or add a bigger capacitor. |
| On 24 V at half drive, dots match and the coil is no hotter than at 12 V (test 11) | Run every punch from the Ender's supply. |
| The coil runs hotter on 24 V | A 24 to 12 V converter, about $10 to $15. |

A page of text is about 2,000 dots. At 5 dots per second, striking alone takes about 7 minutes.

## Later tests

These need parts we don't have:
- **Printed die:** not a later test; the die caps are on the plate. Repeat tests 1 and 6 with each cap.
- **Set screw die:** an M3 set screw (1.5 mm hole) for standard-size dots. Needs its own clip, with a nut pocket.
- **Perkins die:** $8.95 from Perkins. Needs its own holder.
- **24 V solenoid**, run at 20 V from a USB-C charger.

## Log columns

`date`, `tester`, `test` (1 to 11), `solenoid` (1, 2, or 1+2 together), `guide` (1.5, 1.55, 1.6, 1.65), `die` (socket head, groove, cap 1.9, 2.1 or 2.3, or set screw), `die_clip` (14, 16, 18, or 10 with a cap), `paper`, `jack_turns` (from the middle, up is plus), `pulse_ms`, `gap_ms`, `strikes`, `dot_height_mm` (average of 3), `feel_1_to_5`, `torn`, `supply_v` (12 or 24), `drive_pct` and `kick_ms` (from `p`), `v_min` (lowest supply voltage seen), `coil_c` (coil temperature), `photo`, `notes`.

The code also prints a line for every pulse, such as `pulse,12,1+2,25,50,5`: count, solenoids, pulse ms, drive and kick. You can paste it into the sheet.
