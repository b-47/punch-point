# Build the punch test rig

About 2 hours of printing and 1 hour of assembly. Then run the [test plan](test-plan.md).

![The finished rig: a blue frame holds the solenoid upright. The paper table sits under the top jaw, and the die screw hangs through the jaw, held under the jaw by a printed clip.](media/build/12-finished.png)

## What you need

### Printed parts

[`print/all_parts.stl`](print/all_parts.stl) is every part on one plate, about 45 g. Each part already lies the way it must print. Don't rotate them.

If you built version 031, print only [`print/reprint_033.stl`](print/reprint_033.stl): the new table, the pin guides, the 16 die clip and the nut lock, about 8 g. The other die clips and the die caps are in [`print/die_parts.stl`](print/die_parts.stl), for when you need them.

| Setting | Value |
| --- | --- |
| Layer height | 0.2 mm |
| Walls | 4 |
| Top and bottom layers | 5 each |
| Infill | 25%, gyroid |
| Supports, brim | None |
| Filament | PLA |

Sliced for PLA on a Prusa Core One:
- `v033_all_coreone.3mf`: 46 g, 2 h 8 min
- `v033_frame_coreone.3mf`: 30 g, 1 h 12 min
- `v033_reprint_coreone.3mf`: 9 g, 28 min
- `v033_die_coreone.3mf`: 6 g, 29 min

### Hardware

- 1 steel dowel pin, 1.5 x 16 mm, one end rounded
- 3 M3 x 16 screws: jack, table, clamp
- 1 M3 x 20 screw: the die
- 2 M3 x 6 screws: back screws into the solenoid
- 6 M3 nuts
- 1 JF-0826B 12 V solenoid. Keep the rubber washer that comes on its push rod.

Electronics:
- ESP32 board and a data USB cable
- Logic-level MOSFET: IRLB8721 or IRLZ44N
- 1N4007 diode
- 100 ohm and 10k ohm resistors
- 1000 µF capacitor, 25 V or more
- Sealed 12 V adapter, 3 A or more, 5.5 x 2.1 mm barrel plug, and a barrel-jack-to-screw-terminal adapter
- Breadboard and jumper wires

### Tools

2.5 mm hex driver, calipers and small pliers.

## 1. Prepare the prints

1. Look through each pin guide. If a string of plastic crosses the hole, push it out with the pin.
2. Push the pin down through the round hole on top of the coupler. One thin printed layer closes its bottom; the pin breaks through it.
3. Drop an M3 nut, a corner down, into the slot on top of the coupler.
4. Press the knob onto an M3 x 16 head until it bottoms out. This is the jack screw.

## 2. Put the nut in the frame

![A nut going into the slot on the front of the shelf.](media/build/3-frame-nuts.png)

Push an M3 nut into the slot in the shelf. Its hole should line up with the screw hole. The two slots in the top jaw stay empty.

## 3. Fit the jack screw

![The jack screw going up through the shelf from below.](media/build/4-jack.png)

Screw the jack screw up through the shelf, knob down, until its tip stands 2 mm above the shelf. That is the middle of its travel.

## 4. Put the coupler on the push rod

![A nut going into the slot in the coupler's side, and the coupler going down onto the push rod.](media/build/5-coupler.png)

1. Unscrew the acorn nut and rubber washer from the push rod. Hold the plunger so it doesn't slide out.
2. Put the rubber washer back on, then the 3.5 mm stop sleeve. Without the washer, use the 4.5 mm sleeve.
3. Push an M3 nut into the slot in the side of the coupler, as far as it goes.
4. Thread the clamp screw (M3 x 16) into the coupler's front hole and through its nut. Stop before the tip reaches the round hole on top.
5. Hold the plunger by its bottom end and screw the coupler onto the push rod until it stops. Don't force it.
6. Turn the coupler back at least a quarter turn, until the fin on its back points to the solenoid's side with two threaded holes. It should now rock very slightly on the rod, about 0.2 mm.

## 5. Fit the solenoid

![The solenoid sliding into the frame from the front.](media/build/6-slide-in.png)

1. Slide the solenoid in from the front, its side with two threaded holes toward the back plate. The clamp screw points forward.
2. Guide the fin on the back of the coupler between the two ribs on the back plate.
3. Push it back until it touches the back plate.

![Two screws, each with a printed washer, going through the back plate into the solenoid.](media/build/7-back-screws.png)

4. Two of the four slots in the back plate line up with the solenoid's holes. Put an M3 x 6 through each, with a 1 mm printed washer under its head.
5. Press the solenoid down onto the jack screw and tighten the two screws. Don't use longer screws: they can reach the coil.
6. Push the plunger up and let go. It should travel about 7 mm and drop back.

## 6. Fit the table

1. Pick the tightest guide the pin slides through by its own weight. Its grooves give its size: one for 1.5 mm, up to four for 1.65 mm.

![The table from below. The guide goes up into its hole, and a nut into a slot in the key.](media/build/8-table-nut.png)

2. From under the table, push the guide up into its hole, narrow end first, until it stops. Its top should sit level with the table or just below it. Each strike pushes it up against that stop, so it can't come out.
3. Push an M3 nut into the slot in the back of the key, a corner first, as far as it goes. Don't glue it: the slot keeps it from turning.

![The table sliding in from the left, and the table screw going in from the right.](media/build/8-table.png)

4. Slide the table in from the left until it stops on the upright. The groove keeps the nut in.
5. From the right, put the table screw (M3 x 16) through the upright into the nut and tighten it until snug.

## 7. Put in the pin

![Cutaway: the pin dropping through the jaw and the guide.](media/build/9-guide.png)

1. With the plunger at rest, drop the pin through the hole in the top jaw and the guide, rounded end up. It stands on the push rod.

![The clamp screw facing the front, with a hex driver going onto it.](media/build/10-clamp.png)

2. From the front, turn the clamp screw until it stops against the pin, then about an eighth of a turn more. Forcing it can crack the coupler.
3. Push the plunger up and let go ten times. The rounded end should rise out of the guide and drop back each time.
   - Sticks or drops slowly: use a looser guide.
   - Wobbles at the top: use a tighter guide.

   To change the guide, loosen the clamp screw, lift the pin out, take out the table screw and slide the table out. Push the guide out from the top with the hex driver.

## 8. Set the pin height

The tip should rise about 1 mm above the table at the top of the stroke.
1. Push the plunger up from below, by its bottom end, until it stops. Measure the tip's height with the calipers' depth rod.
2. To change it, loosen the back screws half a turn and turn the jack knob. One turn is 0.5 mm. Clockwise from below raises it.
3. Press the solenoid down and retighten the back screws.

## 9. Fit the die

The die is the hex hole in the head of an M3 x 20. A printed clip holds it: ribs in the clip grip the head, and each strike pushes the head up against the clip.

Two nuts on top lock the screw. A printed lock between two rails on the clip stops the lower nut turning. The upper nut is tightened hard down onto it, which locks the screw to it. A nut can only loosen by turning, and neither can.

![The die screw hangs in the jaw's hole. The clip slides onto the jaw from the front. A nut, the nut lock and a second nut go on top.](media/build/11-die.png)

1. Drop the die screw (M3 x 20) head first into the jaw's hole. Its head stands on the table.
2. Hold the screw upright by its top end. Slide the 16 clip (the number is on its front) onto the jaw from the front, until it touches the jaw. The screw goes into the slots in its arms, and the head into the ribbed channel underneath.
3. Push the screw up by its top end until its head stops against the clip. Spin a nut down onto the clip and tighten it by hand.
4. Push the coupler up with a finger so the pin's tip sits in the die's hex hole. Nudge the clip along the jaw, or the screw along its slot, until the pin goes in freely.
5. Drop the nut lock over the nut, between the rails. If it doesn't drop on, turn the nut a little tighter until it does.
6. Spin the second nut down onto the first and tighten it hard with pliers. The lock holds the first nut, so you need only the one tool.
7. Slide a strip of your paper under the die. It should slide with a light drag.
   - Pinched: use the 14 clip.
   - Loose, with room to lift: use the 18 clip.

   To change the clip, take off the top nut, the lock and the lower nut, and pull the clip off to the front.

The hex hole is 2.5 mm across, so dots come out about 2.5 mm wide and a little six-sided. Standard braille dots are about 1.5 mm wide.

### Try a printed die

The three die caps have round holes of 1.9, 2.1 and 2.3 mm, marked by one to three notches. Start with the 2.1 cap.

1. Before step 1, press the cap onto the die screw's head until it bottoms out.
2. Use the clip with the wide channel, number 10, instead of the 16.

## 10. First dot by hand

Any 12 V supply of 2 A or more works for this. Keep your fingers clear of the pin and die.

1. With the supply unplugged, connect one solenoid wire to one side of it.
2. Lay 65 lb cardstock under the die, against the fence on the right.
3. Plug in. Touch the other wire to the supply's other side for under half a second.
4. Adjust one thing at a time:
   - No dot or faint: raise the pin a quarter turn of the jack knob.
   - Torn: lower the pin a quarter turn, or polish the tip more.
   - Flat top: raise the pin a quarter turn, or use the clip with the next lower number.

Wait a few seconds between taps. Holding longer only heats the coil.

## 11. Wire the electronics

Unplug the adapter whenever you change a wire.

![Circuit diagram: the 12 V adapter powers the solenoid through the MOSFET, with the diode across the solenoid. The ESP32 switches the MOSFET.](media/circuit.svg)

1. Adapter + to one breadboard rail (+12 V), − to the other (ground).
2. Capacitor across the rails: long leg to +12 V, striped side to ground.
3. MOSFET in the breadboard. Label facing you, legs down: gate, drain, source.
4. Solenoid between +12 V and the drain.
5. Diode across the solenoid: striped end to +12 V. Backwards, it shorts the adapter.
6. Source to ground.
7. 100 ohm from the gate to ESP32 GPIO 4.
8. 10k ohm from the gate to ground. It keeps the solenoid off at startup.
9. ESP32 GND to the ground rail.

The ESP32 runs on USB power. Never connect 12 V to it. A second solenoid gets its own copy of the circuit on GPIO 13.

## 12. Load the code

1. In VS Code, install the pioarduino IDE extension.
2. Open [`firmware/punch_test/`](firmware/punch_test/).
3. In the status bar, pick `esp32dev`, or `esp32-s3` for S3 boards.
4. Upload, then open the Serial Monitor.

## 13. Fire with the electronics

Lay cardstock under the die and type a command:

| Command | Does |
| --- | --- |
| `f 25` | One 25 ms pulse |
| `f 25 2` | One 25 ms pulse on solenoid 2 |
| `f 25 12` | Solenoids 1 and 2 together |
| `r 20 25 500` | 20 pulses of 25 ms, one every 500 ms |
| `w 5 40 5` | Each press of the BOOT button fires the next length: 5, 10, up to 40 ms |
| `p 50 5` | Drive for a 24 V supply: full power for 5 ms, then on half the time. `p 100` is full power. |
| `s` | Stop |

Pulses are capped at 100 ms, and the coil rests at least 3 times as long as each pulse.

Now run the [test plan](test-plan.md).

## If something goes wrong

| Problem | Fix |
| --- | --- |
| Nothing fires | Check adapter power, MOSFET pin order, and the ESP32 ground wire. |
| Adapter cuts out | The diode is backwards. |
| Solenoid stays on | Check the 10k resistor and MOSFET pins. |
| Plunger sticks | Try a looser guide. If it only sticks with the pin clamped, loosen the back screws, hold the plunger up, and retighten. |
| Pin doesn't reach the paper | Raise the jack. |
| Pin slides in the coupler | Tighten the clamp screw slightly. |
| Paper tears | Check the tip enters the middle of the die hole, then lower the pin a quarter turn. |
| Dots off center | Loosen the top die nut and lift the lock, hold the plunger up, nudge the clip until the pin goes in freely, then refit the lock and retighten. |
| Dots fade during a session | Check the back screws are tight and the jack knob hasn't turned. |
| Table nut turns | Push it fully into its slot, a corner first. |
| Coupler cracks | Reprint it from `print/small_parts.stl`, and tighten the clamp gently. |
| A part splits along its layers | Reprint in plain PLA or PETG. |

## Change the model

The model is [`cad/punch_rig_033.scad`](cad/punch_rig_033.scad). After changing it, export the STLs in `print/`, rebuild `all_parts.stl`, and run `python3 tools/print_check.py` and `python3 tools/build_guide_images.py`.
