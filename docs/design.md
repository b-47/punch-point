# How the head works

![The whole head: six solenoids in a ring, a red die bar across the top, and a strip of paper under it.](img/head.png)

Six solenoids stand in a ring. Each one swings a lever, and each lever lifts one steel pin. The six pins stand in the middle in the pattern of a braille cell, so one strike makes a whole letter.

The numbers on this page come from the model and from calculations. The [tests](tests.md) will replace them with measured ones.

## One strike

![The head cut through its middle. On the left a lever at rest, on the right a lever at its stop with its pin up in the die.](img/inside.png)

1. The ESP32 board switches a solenoid on. The nut on its rod pushes the bottom of a lever.
2. The lever turns on a steel axle. A second steel pin in its top, the finger, swings up.
3. The finger lifts the punch pin through the block. The pin presses the paper into a round cup in the die bar. That is the dot.
4. The finger meets the underside of the block and stops. The pin can't go higher, no matter how hard the solenoid pushes.
5. The solenoid switches off. Its own spring pulls the lever back, and the pin drops by its own weight.

A solenoid is 22 mm wide and the dots are 2.5 mm apart. That is why the solenoids lie in a ring and work through levers. All six levers are the same part.

The dots come up on top of the paper. Seen from above, dot 1 is at the top left, so the text is not mirrored.

## Why every dot comes out the same

No screw, knob or ruler sets anything on this head. Three fixed lengths set the height of a dot:

| Length | Size | What fixes it |
| --- | --- | --- |
| Pin | 16 mm | The steel pin itself |
| Block, from the paper's face to the stop | 14.6 mm | One printed part, 73 layers |
| Gap between the paper's face and the die | 1.05 mm | One printed part, 7 layers |

The pin's tip always stops 1.4 mm above the paper's face. The die is 1.05 mm above it. So the tip goes 0.35 mm past the die, and the paper's own thickness adds the rest.

You can take the head apart and put it back. The parts seat on the same printed faces, so the heights come back.

To change something, you swap a numbered part or type a number that the board remembers:

| To change | Do this |
| --- | --- |
| The height of the dots | Fit another die bar. The number on its side is its gap: 0.90 for taller dots, 1.20 for lower dots. |
| The width of the dots | Fit a die bar with another cup: 2.0, 2.1 or 2.2 mm. |
| The time and power of a strike | Type `set` and the setting. It stays after a reset. |

Expected dot heights, in mm. Braille needs about 0.5.

| Paper | Gap 0.90 | Gap 1.05 | Gap 1.20 |
| --- | --- | --- | --- |
| 20 lb copy paper | 0.58 | 0.43 | 0.28 |
| 65 lb cardstock | 0.68, but it rubs | 0.53 | 0.38 |
| 80 lb braille paper | does not fit | 0.57 | 0.42 |
| 100 lb cardstock | does not fit | 0.61 | 0.46 |

"Does not fit" means that a finished dot can't slide out from under the die.

## What keeps the parts in place

- **Nuts:** the slot has the shape of the nut, so the nut can't turn. It clicks past two small bumps and stays in when you turn the part over.
- **Screws:** each one goes into a steel nut or into the solenoid's steel frame, never into plastic.
- **Pins:** the block guides each pin along 14.6 mm, so it stays upright while the finger under it tilts.
- **Levers:** each axle drops into a seat behind a wall 2.7 mm high. With the block on, a lever can rise only 1.1 mm, so it can't get out.
- **Die bar:** two steel pins line it up with the block, and two long screws hold it down.

## How hard it strikes

A simulation compares the head with the single-solenoid test rig, which made good dots. It uses an estimated curve for the solenoid's force. Trust the comparison more than the values.

| Setup | Strongest paper it can press to the stop |
| --- | --- |
| Test rig at 12 V | 27 N |
| This head at 12 V | 49 N |
| This head, 24 V for the first 5 ms and then 12 V | 113 N |

The lever is the reason. It turns the solenoid's long stroke into 2.4 times the force.

Six dots at once push the middle of the die bar up by 0.04 to 0.08 mm. One dot alone barely moves it. A letter with six dots may be that much lower than a letter with one.

## Size and weight

The head with six solenoids is 144 mm wide, 133 mm deep and 73 mm tall. It weighs about 0.6 kg. The printed parts are about 65 g of that.

## What could go wrong

| Risk | What you would see | What to do |
| --- | --- | --- |
| Only their weight brings the pins back | Weak or missing dots when you strike fast | Strike slower. Then try small magnets in the fingers. |
| Plastic settles under the two long screws, and they work loose | The marker line across a screw head no longer meets | Tighten the screw, then lock its head with a drop of nail polish. |
| The steel fingers wear into the plastic stop | Dots slowly get taller | Glue a thin steel strip to the stop, and make the block that much thinner. |
| The printed die wears | Dot 500 is lower than dot 1 | Go to the metal die sooner. |
| The dots are about 1.9 mm wide, more than standard braille | A reader says neighboring dots run together | Grind the pin tips to 1 mm and print a 1.6 mm cup. |
| The coils heat the printed base | The base feels soft or a solenoid tilts | The code limits heating. For long runs, print the base in PETG, which takes more heat than PLA. |

## From this head to an embosser

This die bar stands on two posts, so only a strip up to 32 mm wide fits through. In the finished machine the head moves under a full sheet, and a metal die sits on a stiff beam above it. The rest of the head stays as it is.
