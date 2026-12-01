# Test plan for the punch test rig

Run the tests in order; each uses the settings found by the one before. Log every result in a copy of [`test-log.csv`](test-log.csv).

## Before each session

1. Note the date, tester, solenoid, guide and die.
2. Check the carrier screws, thumb nut, back screws, die lock nut and clamp screw are tight.
3. Unplug the 12 V adapter whenever your fingers are near the pin or die.

## Judging a dot

- **Height:** zero the calipers on flat paper beside the dot, then close them gently over it. Average 3 dots. Target: about 0.5 mm.
- **Feel:** 1 = can't feel it, 3 = readable, 5 = as crisp as a Perkins brailler. A braille reader's rating counts most.
- **Damage:** torn or cracked, yes or no.
- **Photo:** each strip next to a ruler.

## The tests

### 1. First dot

1. Use 65 lb cardstock, with the die set as in build step 10.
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
3. Check the pin tip, the die, the frame and the coupler for wear or cracks.
4. Check the nut is still level with the push rod's end and the rubber washer is whole.

### 7. Reading test

Emboss a short word, using the tick marks for columns and cells and the shims for rows. Ask Addison or another braille reader to read and rate it.

### 8. Second solenoid

Repeat test 2 with solenoid 2.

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

A page of text is about 2,000 dots. At 5 dots per second, striking alone takes about 7 minutes.

## Later tests

These need parts we don't have:
- **Set screw die:** an M3 set screw (1.5 mm hole) for standard-size dots. Stores only sell short ones, so it needs a new carrier.
- **M4 set screw die:** a 2.0 mm hole. Needs a carrier for M4 nuts.
- **Perkins die:** $8.95 from Perkins. Needs its own carrier.
- **24 V solenoid**, run at 20 V from a USB-C charger.

## Log columns

`date`, `tester`, `test` (1 to 8), `solenoid` (1 or 2), `guide` (1.7, 1.8, 1.9), `die` (socket head or set screw), `paper`, `jack_turns` (from the middle, up is plus), `pulse_ms`, `gap_ms`, `strikes`, `dot_height_mm` (average of 3), `feel_1_to_5`, `torn`, `photo`, `notes`.

The code also prints a line for every pulse, such as `pulse,12,1,25`, which you can paste into the sheet.
