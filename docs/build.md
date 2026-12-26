# Build the head

Start with two solenoids, for dots 1 and 4. Together they strike the letter c. When they work, add the other four.

![The head with two solenoids. Two printed legs stand in for the missing ones, and a paper strip runs under the red die bar.](img/bench.png)

## What you need

| Part | For two solenoids | For six |
| --- | --- | --- |
| JF-0826B solenoid, 12 V | 2 | 6 |
| Steel dowel pin, 1.5 x 16 mm, one end rounded | 8 | 20 |
| M3 x 6 socket head screw | 4 | 12 |
| M3 x 16 socket head screw | 2 | 0 |
| M3 x 20 socket head screw | 2 | 2 |
| M3 hex nut | 4 | 2 |

You also need PLA, a 2.5 mm hex key, calipers, a marker and the [electronics](#10-wire-it).

## 1. Measure your solenoids and pins

The model uses the sizes in this table. If yours differ, change the number behind the name in `cad/params.py`. Then run `uv run cad/build.py check print` to make new print files.

| Measure | Model | Fine if | Name |
| --- | --- | --- | --- |
| With the plunger pushed all the way in: front plate to the tip of the round nut | 18 mm | 17.5 to 18.5 | `CROWN` |
| Front plate to the middle of the first threaded hole | 7.3 mm | 7.0 to 7.6 | `SOL_HOLE_S` |
| The two threaded holes, along the solenoid | 13.8 mm apart | 13.1 to 14.5 | `SOL_HOLE_S` |
| The two threaded holes, across the solenoid | 11.5 mm apart | 11.1 to 12.0 | `SOL_HOLE_W` |
| Length of a steel pin | 16 mm | 15.9 to 16.1 | `PIN_L` |

The front plate is the end with the thin rod. For the punch pins, pick pins whose lengths are within 0.05 mm of each other.

If a solenoid has lost its round nut and rubber washer, print `rod_cap.stl`. It takes one M3 nut and screws onto the rod.

## 2. Print the fit coupon

Print `print/coupon.stl` at 0.2 mm. It takes about 20 minutes. Each row has one kind of hole in several sizes, with the smallest at the cut corner.

![The fit coupon with its rows named: finger holes in the front, then bores, grips, notches and nut slots.](img/coupon.png)

| Row | Pick | Expected | Name |
| --- | --- | --- | --- |
| Bore | The smallest hole that a pin falls through on its own | 3rd, 1.65 | `BORE` |
| Grip | The largest hole that still holds a pin when you shake the coupon | 3rd, 1.50 | `GRIP` |
| Notch | The smallest slot where a pin lying in it turns freely | 3rd, 1.70 | `NOTCH` |
| Finger | The largest hole that still holds a pin when you pull it by hand | 3rd, 1.55 | `FINGER` |
| Nut slot | The smallest slot that a nut clicks into. Turn the coupon over: the nut must stay. | 2nd, 5.8 | `SLOT_W` |

If you picked the expected sizes, print the files as they are. If not, put your sizes in `cad/params.py` and run `uv run cad/build.py check print`.

## 3. Print the parts

![The printed parts, each the way it lies on the bed: base, block, die bar, lever, leg and coupon.](img/printed.png)

Each file already lies the way it prints. Use PLA, without supports or a brim.

| Print | Layer height | Walls and infill | On a Prusa Core One |
| --- | --- | --- | --- |
| `base.stl` | 0.28 mm | 2 walls, 15% gyroid | 34 g, 58 min |
| `block.stl`, 2 `lever.stl`, 2 `leg.stl` | 0.2 mm | 3 walls, 20% gyroid | 18 g, 54 min |
| `die_bar_cup2.1_gap1.05.stl` | 0.15 mm, first layer 0.2 mm | 4 walls, 25% gyroid | 8 g, 29 min |
| Later, for six solenoids: 4 more `lever.stl` | 0.2 mm | 3 walls, 20% gyroid | 8 g, 23 min |

Don't change the layer heights of the block and the die bar. They set the height of the dots.

Push a pin through each of the six holes in the block to clear any strings.

## 4. Click the nuts in

![One nut on its way into the slot in a post, corner first, and one in place.](img/nuts.png)

1. Push an M3 nut, a corner first, into the slot in each of the two posts of the base. Use the end of the hex key for the last bit.
2. Turn the base over and shake it. Both nuts must stay in.
3. Do the same with the slot in each leg.

## 5. Put the steel pins in the levers

![A lever with its two steel pins beside it, and one with both pins in.](img/lever.png)

1. Finger: push a pin into the hole in the lever's nose, flat end first, until it stops.
2. Axle: push a pin through the square hole until it stands out 5 mm on each side. The single wide hole in the coupon is a gauge. Lay the lever on the coupon with the axle in that hole, and push until the axle hits the bottom.

## 6. Hang the levers in the base

![The base cut open. A lever goes up its slot from below, over a low wall and down into its seat.](img/lever_in.png)

Each arm of the base has the number of its dot. For two solenoids, use 1 and 4.

1. Hold the base with its posts up. Push a lever up its slot from below, finger towards the middle.
2. When its axle is above the low wall, pull the lever towards the middle and let it drop into its seat. It must swing freely.
3. Rest the arms of the base on a mug or a roll of tape, 75 to 100 mm wide. The levers hang inside.

## 7. Close the head

![All parts of the head, pulled apart in the order they go together.](img/exploded.png)

1. Put the block on the two posts, round step down.
2. Drop a pin, rounded end up, into the hole next to each lever. It stands on the finger. Leave the other holes empty.
3. Push a pin, rounded end up, into each of the two square holes until it stops. These two locate the die bar.
4. Put the die bar over the two locating pins, cups down.
5. Put in the two M3 x 20 screws. Tighten them until they are snug, with the short end of the hex key.
6. Draw a line with the marker across each screw head and onto the bar. If the two halves of a line no longer meet, that screw has turned.

From now on nothing can fall out, so you can turn the head over.

## 8. Fit the solenoids and legs

![A solenoid on its way up from below. The lip of the lever goes between the rubber washer and the front plate.](img/solenoid_in.png)

1. Push the plunger half way in and hold it, so that the rubber washer stands away from the front plate.
2. Bring the solenoid up against the arm, threaded holes up. The lip of the lever goes between the washer and the front plate.
3. Put in two M3 x 6 screws from above. Two of the four holes line up. Don't use longer screws, because they can reach the coil.
4. Let go of the plunger. Its spring pulls the lever back.
5. Put a leg under arm 3 and one under arm 6. Hold each with an M3 x 16 through one of the round holes.

## 9. Check it by hand

1. Push each plunger in by its tail. You should feel a hard stop. Look under the bar: the pin's tip must stand in its cup.
2. Let go. The pin must drop below the paper's face.
3. Slide a strip of cardstock under the bar. It must pass freely.

A pin that hangs up usually has a string of plastic in its hole. Take the bar off and push the pin through a few times.

## 10. Wire it

![One solenoid's circuit: ESP32 pin, 100 ohm resistor, MOSFET, solenoid and diode, with a 12 V supply and a capacitor.](img/circuit.svg)

For each solenoid: a logic-level MOSFET (IRLB8721 or IRLZ44N), a 1N4007 diode, a 100 ohm resistor and a 10,000 ohm resistor. For all of them together: an ESP32 board, a 1000 µF capacitor and a sealed 12 V supply, 3 A or more.

The test rig's two circuits fit as they are. The one on GPIO 4 is dot 1, and the one on GPIO 13 is dot 4.

## 11. Load the code

1. Open the folder `firmware/head` in VS Code with the pioarduino extension.
2. For an ESP32-S3 board, pick `esp32-s3` at the bottom of the window.
3. Upload, then open the serial monitor.

## 12. Strike the first dots

1. Plug in the 12 V supply. Keep your fingers away from the pins and levers.
2. Without paper, type `r 100 500 14`. In its first strikes, each steel finger presses a small groove into the plastic stop. Do this once, before you judge any dots.
3. Cut a strip of 65 lb cardstock, 32 mm wide or less. Slide it under the die bar.
4. Type `f 1`, then `f 4`, then `f 14`. Move the strip a little each time.
5. After the first day, tighten the two long screws once more and draw new lines. New plastic settles a little.

| Type | What happens |
| --- | --- |
| `f 14` | Strikes dots 1 and 4 once |
| `r 20 500 14` | Strikes them 20 times, one strike every 500 ms |
| `t ca` | Strikes a word. Move the paper and press the BOOT button for each letter. |
| `s` | Stops |
| `set` | Shows the settings |
| `set pulse 30` | Changes a setting and remembers it |

If the supply switches off when both fire, type `set apart 30`. The dots of one letter then strike one after the other.

Next: [test the head](tests.md).
