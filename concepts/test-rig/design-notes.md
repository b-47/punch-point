# Test rig design notes

The rig embosses one braille dot at a time with one solenoid. It answers three questions before we design the full embosser: is a $3 solenoid strong enough, which settings work, and how fast can one pin go.

To build it, see the [build guide](build-guide.md). To run it, see the [test plan](test-plan.md).

## How it works

![Cutaway of the rig: the plunger rises, and the pin pushes the paper up into the die.](media/strike.gif)

- The solenoid stands under the paper. When it fires, its plunger rises 7 mm.
- The pin is a 1.5 mm steel dowel with a rounded end. It stands on the end of the push rod, so the strike goes steel to steel.
- A printed coupler hangs on a nut on the push rod. A clamp screw holds the pin in it, so the pin always comes back down with the plunger.
- A printed guide just under the paper holds the pin straight. The coupler can slide 0.5 mm on its nut, so the guide alone sets where the pin goes.
- The pin pushes the paper up into the die, the hex hole in a steel screw head. The dot faces up.

## What we took from other embossers

| Source | What it does | What we took |
| --- | --- | --- |
| [BrailleRAP](https://www.raspberrypi.com/news/open-source-braille-embosser-hackspace-78/), open source, same solenoid | Filed set screw on the plunger, printed guide in four fit sizes, set screw hex hole as the die | Steel pin, steel die, thread-set heights, guides in sizes, die aligned to the pushed-up pin |
| Commercial embossers ([WO2009065115A1](https://patents.google.com/patent/WO2009065115A1/en)) | Pins in bored guides, dimpled anvil; the pin is smaller than the dot | The die, not the pin, sets dot width |
| [Slate and stylus](https://en.wikipedia.org/wiki/Slate_and_stylus) | Blunt stylus into a 1.5 mm pit | A die hole about the size of a dot works |

BrailleRAP reported two problems, and the rig is built around both:
- **Printed dies fall apart** "after a few dots". Our die is steel.
- **A stylus fixed to the plunger can jam** when the solenoid sits crooked. BrailleRAP lines up each solenoid by hand. Our coupler floats instead, so no lining up is needed.

## The die

The die is the 2.5 mm hex hole in an M3 socket head screw, which we have. Dots come out about 2.5 mm wide; braille is about 1.5 mm. That is fine for force, speed and wear tests, but too wide for a fair reading test.

An M3 set screw has a 1.5 mm hole. With this pin it should give a dot about 1.6 mm wide and 0.35 to 0.5 mm tall.

This carrier would need one over 20 mm long, but stores sell M3 set screws only up to about 12 mm. Using one needs a new carrier that holds a short set screw near the paper.

## Parts

| Part | Job |
| --- | --- |
| Frame | One piece from solenoid to die, so strike forces stay inside it. Prints on its back so strikes pull along the layers. |
| Table | Holds the paper. Tick marks every 2.5 and 6 mm. Slides in, one thumb nut. |
| Pin guide, 3 sizes | 1.7, 1.8 or 1.9 mm hole; keep the one that fits. Printers make small holes slightly off. |
| Coupler | Joins pin to push rod. A fin between two ribs on the frame stops it turning. |
| Die carrier | Holds the die screw. Slides 1.2 mm so the pin can pull it into line before you tighten it. |
| Stop sleeve, 2 sizes | Sets the 7 mm stroke. The 3.5 mm one sits on the solenoid's rubber washer, which softens each landing. The 4.5 mm one is for no washer. |
| Jack screw and knob | Sets the pin height, 0.5 mm a turn. |
| Fence shims | Move the paper 2.5, 5 or 10 mm. |

## Assumptions to check

| Assumption | Checked by |
| --- | --- |
| 12 V at 2 A embosses 65 lb cardstock | Test 1 |
| A 7 mm stroke is enough. The solenoid pulls hardest at the end of its stroke, where the dot forms. | Tests 1 and 2 |
| 0.5 mm of float covers a crooked solenoid | Build step 8: the plunger moves freely with the pin clamped |
| The rubber washer is about 1 mm thick | Build step 6: about 7 mm of travel |
| The coupler survives the clamp and the landings | Test 6 |
| A good dot is about 0.5 mm tall, 1.5 mm wide ([Specification 800](https://www.brailleauthority.org/node/63)) | Measure, and Addison reads them |

## Checked in the 3D model

- No part collides at rest or at full stroke, at every jack setting, or while parts slide in.
- The coupler can turn about 4 degrees; it would need 15 to touch the frame.
- The pin's tip never leaves the guide.
- Every part prints without supports (`tools/print_check.py`).

## What the rig can't test

Paper feeding, moving the pin across a page, six pins at once, and long-term wear.

Older versions are in [`cad/iterations/`](cad/iterations/). Each file's header says what changed.
