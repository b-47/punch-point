# Test rig design notes

The rig embosses one braille dot at a time with one solenoid. It answers three questions before we design the full embosser: is a $3 solenoid strong enough, which settings work, and how fast can one pin go.

To build it, see the [build guide](build-guide.md). To run it, see the [test plan](test-plan.md).

## How it works

![Cutaway of the rig: the plunger rises, and the pin pushes the paper up into the die.](media/strike.gif)

- The solenoid stands under the paper. When it fires, its plunger rises 7 mm.
- The pin is a 1.5 mm steel dowel with a rounded end. It stands on the end of the push rod, so the strike goes steel to steel.
- A printed coupler screws onto the push rod through a nut held inside it. A clamp screw holds the pin in it, so the pin always comes back down with the plunger.
- A printed guide in the table, just under the paper, holds the pin straight. The coupler can shift about 0.2 mm on the rod, so the guide sets where the pin goes.
- The guide goes in from below and stops in a cone. When the pin drags it up, it only pushes it harder into its seat.
- The pin pushes the paper up into the die, the hex hole in a steel screw head. The dot faces up.

## What we took from other embossers

| Source | What it does | What we took |
| --- | --- | --- |
| [BrailleRAP](https://www.raspberrypi.com/news/open-source-braille-embosser-hackspace-78/), open source, same solenoid | Filed set screw on the plunger, printed guide in four fit sizes, set screw hex hole as the die | Steel pin, steel die, a thread-set pin height, guides in sizes, die aligned to the pushed-up pin |
| Commercial embossers ([WO2009065115A1](https://patents.google.com/patent/WO2009065115A1/en)) | Pins in bored guides, dimpled anvil; the pin is smaller than the dot | The die, not the pin, sets dot width |
| [Slate and stylus](https://en.wikipedia.org/wiki/Slate_and_stylus) | Blunt stylus into a 1.5 mm pit | A die hole about the size of a dot works |

BrailleRAP reported two problems, and the rig is built around both:
- **Printed dies fall apart** "after a few dots". Our die is steel.
- **A stylus fixed to the plunger can jam** when the solenoid sits crooked. BrailleRAP lines up each solenoid by hand. Our coupler floats about 0.2 mm instead, which covers small offsets.

## The die

The die is the 2.5 mm hex hole in an M3 socket head screw, which we have. Dots come out about 2.5 mm wide and a little six-sided; braille is about 1.5 mm. That is fine for force, speed and wear tests, but too wide for a fair reading test.

**No thread holds the die.** The screw hangs head down through the jaw. A printed clip slides onto the jaw from the front. Its top arm rests on the jaw, and the screw's head slides into a ribbed channel in its lower arm.

A strike pushes the head up against the channel's roof, and the roof against the jaw. Between strikes, the ribs hold the head up and the top arm holds the clip up. Two nuts on top lock the screw: a printed lock between rails on the clip holds the lower one, and the upper one is tightened hard onto it, steel on steel. A nut can only loosen by turning on the screw, and neither can.

Why nuts fail here: a nut tightened onto plastic loses its grip within minutes. Tightening stretches the steel screw only a few thousandths of a mm, and the plastic under the nut settles by more than that. A loose nut on a screw that is struck turns a little at each blow.

In version 031 the nuts walked up the die screw until it dropped. Version 032 relied on two nuts tightened hard against each other, which is easy to get wrong.

The clip's roof sets the gap between the die and the table, so the paper slides under it. Clips come in 0.2 mm steps. The jack sets how far the pin goes into the die.

Other dies, to compare:
- **Printed caps** with 1.9, 2.1 and 2.3 mm round holes press onto the screw head. Free, round, and a printed die is what a six-pin head would most likely use. The risk is wear: compare dot 1 and dot 500 (test 6).
- **An M3 set screw** has a 1.5 mm hex hole: a dot about 1.6 mm wide. Stores sell them up to about 12 mm long. It would need its own clip, with a nut pocket.
- **A Perkins brailler die** costs $8.95 from Perkins. We can design its holder once we measure one.

## Parts

| Part | Job |
| --- | --- |
| Frame | One piece from solenoid to die, so strike forces stay inside it. Prints on its back so strikes pull along the layers. |
| Table | Holds the paper. Tick marks every 2.5 and 6 mm. Slides in; one screw from the side into a nut in it. The nut's slot is 0.9 mm off the bottom and rests on the frame, so it can't turn. |
| Pin guide, 4 sizes | 1.5 to 1.65 mm hole; keep the one that fits. Printers make small holes slightly off: 1.7 to 2.0 all came out loose. Goes into the table from below; three ribs grip it. |
| Coupler | Screws onto the push rod and holds the pin. A fin between two ribs on the frame stops it turning. |
| Die clip, 4 sizes | Holds the die screw's head and sets the die's height: 14, 16 and 18 for the screw head, 10 for a die cap. Nudge it along the jaw to line the die up with the pin. |
| Nut lock | A plate with a 12-point hole over the lower die nut, between rails on the clip, so the nut can't turn. |
| Die caps, 3 sizes | Printed round dies, to compare with the steel one. |
| Stop sleeve, 2 sizes | Sets the 7 mm stroke. The 3.5 mm one sits on the solenoid's rubber washer, which softens each landing. The 4.5 mm one is for no washer. |
| Jack screw and knob | Sets the pin height, 0.5 mm a turn. |
| Fence shims | Move the paper 2.5, 5 or 10 mm, for embossing letters later. Not on the plate yet: `print/shims.stl`. |

## Assumptions to check

| Assumption | Checked by |
| --- | --- |
| 12 V at 2 A embosses 65 lb cardstock | Test 1 |
| A 7 mm stroke is enough. The solenoid pulls hardest at the end of its stroke, where the dot forms. | Tests 1 and 2 |
| 0.2 mm of float covers a crooked solenoid | Build step 7: the plunger moves freely with the pin clamped |
| The rubber washer is about 1 mm thick | Build step 5: about 7 mm of travel |
| The coupler survives the clamp and the landings | Test 6 |
| The die doesn't move over 500 strikes | Test 6: the paper still slides under it the same |
| A good dot is about 0.5 mm tall, 1.5 mm wide ([Specification 800](https://www.brailleauthority.org/node/63)) | Measure, and Addison reads them |

## Checked in the 3D model

- No part collides at rest or at full stroke, at every jack setting, or while parts slide in.
- The coupler can turn about 4 degrees; it would need 15 to touch the frame.
- The pin's tip never leaves the guide.
- Every part prints without supports, and no two parts on a plate touch (`tools/print_check.py`).

## What the rig can't test

Paper feeding, moving the pin across a page, six pins at once, and long-term wear.

Older versions are in [`cad/iterations/`](cad/iterations/). Each file's header says what changed.
