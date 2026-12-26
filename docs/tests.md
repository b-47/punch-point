# Test the head

Do the tests in this order. Write each result in a copy of [`test-log.csv`](test-log.csv). The code prints a line for every strike with the settings it used.

The test rig made good dots, but not the same dot twice. So test 2 matters most.

To measure a dot, zero the calipers on flat paper beside it. Then close them gently over the dot. The target is 0.5 mm.

## 1. First dot

1. Use 65 lb cardstock and the `cup 2.1 gap 1.05` die bar.
2. Type `f 1`, then `f 4`, each on fresh paper.

**Good:** both dots are round and full, and the paper is not torn.

## 2. The same dot every time

1. Type `r 20 1000 14`. Pull the strip about 6 mm after each strike.
2. Measure all 20 dots of pin 1 and all 20 of pin 4.
3. Take off the die bar and the block, and put them back. Strike and measure 5 more.

**Good:** the tallest and the lowest dot of each pin differ by 0.1 mm or less. After you put the head back together, the average moves by 0.05 mm or less.

## 3. Papers

Strike 5 dots in each paper: 20 lb copy paper, 65 lb cardstock, 80 lb braille paper and 100 lb cardstock. Use this table to change the die bar.

| Result | Fit this die bar |
| --- | --- |
| Dots lower than 0.45 mm | Gap 0.90 |
| Dots taller than 0.6 mm, torn, or caught under the bar | Gap 1.20 |
| Dots with a sharp ring or a torn edge | Cup 2.2 |
| Dots wide and flat | Cup 2.0 |

**Good:** one die bar suits all the papers you need, or you know which bar goes with which paper.

## 4. Shortest pulse

1. Type `set pulse 8`, strike 3 dots, and go up in steps of 2 ms.
2. Find the shortest pulse that makes full dots. Set the pulse to 1.5 times that.

**Good:** 25 ms or less.

## 5. Speed

1. Type `r 20 300 14` and pull the paper steadily. Count missing or weak dots.
2. Repeat with 200, 150 and 100 ms in place of 300.

**Good:** no missing dots at 200 ms, which is 5 letters a second. If dots go missing, the pins fall back too slowly.

## 6. Heat and the stop

1. Take the paper out and type `r 1000 300 14`. It takes 5 minutes.
2. Measure the temperature of the coils and of the arms of the base.
3. Strike 5 dots and compare their height with test 2.

**Good:** the arms stay under 45 °C, because PLA gets soft at about 55 °C. The height is within 0.05 mm of test 2, so the steel fingers don't wear into the stop.

## 7. Wear of the die

1. Strike 500 dots in the same paper, about 12 strips.
2. Compare the height of the first 5 and the last 5.
3. Look at the marker lines on the two long screws, and at the cups.

**Good:** the heights differ by 0.05 mm or less, and both lines still meet.

## 8. Reading

Ask a braille reader to read and rate a strip: 1 is unreadable, 3 is readable, 5 is as crisp as a Perkins brailler. Ask whether the two dots of a c feel like two dots.

## When to buy four more solenoids

Buy them when tests 1 to 5 are good in 65 lb cardstock. Then build all six stations and repeat the tests with `f 123456`. Also check two more things:

- **All six at once:** compare the dots of a full cell with single dots. If the supply drops out, type `set apart 10`.
- **Uneven letters:** compare a dot of a full cell with a dot alone. More than 0.1 mm apart means that the die bar bends too much.

## What the columns of the log mean

| Column | What to write |
| --- | --- |
| `test` | The number of the test, 1 to 8 |
| `die_bar` | Its two numbers, such as `2.1 1.05` |
| `pulse_ms`, `apart_ms`, `volts` | The settings from the strike line |
| `every_ms` | Time from one strike to the next |
| `dot` | Which pin made the dot, 1 to 6 |
| `height_mm` | One dot per row. Test 2 needs every dot. |
| `feel_1_to_5` | The reader's rating |
| `coil_c`, `base_c` | Temperatures in °C |
