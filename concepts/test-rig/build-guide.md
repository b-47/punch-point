# Build the punch test rig

About 2 hours of printing and 1 hour of assembly. Then run the [test plan](test-plan.md).

![The finished rig: a blue frame holds the solenoid upright. The paper table sits under the top jaw, and an orange carrier on the jaw holds the die.](media/build/12-finished.png)

## What you need

### Printed parts

[`print/all_parts.stl`](print/all_parts.stl) is every part on one plate, about 45 g. Each part already lies the way it must print. Don't rotate them.

| Setting | Value |
| --- | --- |
| Layer height | 0.2 mm |
| Walls | 4 |
| Top and bottom layers | 5 each |
| Infill | 25%, gyroid |
| Supports, brim | None |
| Filament | PLA. Silk PLA works but is weaker between layers. |

For a Prusa Core One, `v030_frame_coreone.3mf` and `v030_parts_coreone.3mf` are already sliced.

### Hardware

- 1 steel dowel pin, 1.5 x 16 mm
- 5 M3 x 16 screws: jack, table, two carrier screws, clamp
- 1 M3 x 20 screw: the die
- 2 M3 x 6 screws: back screws into the solenoid
- 8 M3 nuts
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

2.5 mm hex driver, calipers, small pliers, a drill, and 400 and 1000 grit sandpaper.

## 1. Prepare the prints

1. Look through each pin guide. If a string of plastic crosses the hole, push it out with the pin.
2. Drop an M3 nut into the slot on top of each coupler.
3. Press the knob onto an M3 x 16 head until it bottoms out. This is the jack screw.
4. Press an M3 nut into the thumb nut.

## 2. Round the pin's end

![Left, a dowel pin as bought. Right, the same pin with one end rounded.](media/build/1-pin.png)

1. Measure the pin's width and write it down.
2. Wearing safety glasses, chuck the pin in a drill with 3 mm sticking out.
3. With the drill running slowly, sand the end into a dome with 400 grit, then polish with 1000 grit.

A fingernail should catch on nothing. Pressed into cardstock on a mouse pad, it should leave a round dent, not a cut.

## 3. Put the nuts in the frame

![Three nuts going into slots on the front of the frame.](media/build/3-frame-nuts.png)

Push an M3 nut into each of the two slots in the top jaw and the one in the shelf. Each nut's hole should line up with its screw hole.

## 4. Fit the jack screw

![The jack screw going up through the shelf from below.](media/build/4-jack.png)

Screw the jack screw up through the shelf, knob down, until its tip stands 2 mm above the shelf. That is the middle of its travel.

## 5. Put the coupler on the push rod

![The coupler sliding onto the nut on the push rod.](media/build/5-coupler.png)

1. Unscrew the acorn nut and rubber washer from the push rod. Hold the plunger so it doesn't slide out.
2. Put the rubber washer back on, then the 3.5 mm stop sleeve. Without the washer, use the 4.5 mm sleeve.
3. Screw an M3 nut onto the push rod until the rod's end is level with the nut's top. It must not sit below the nut.
4. Thread the clamp screw (M3 x 16) into the coupler's end hole and through its nut. Stop before the tip reaches the round hole on top.
5. Slide the coupler onto the nut, open side first.

## 6. Fit the solenoid

![The solenoid sliding into the frame from the front.](media/build/6-slide-in.png)

1. Slide the solenoid in from the front, its side with two threaded holes toward the back plate. The clamp screw points forward.
2. Guide the fin on the back of the coupler between the two ribs on the back plate.
3. Push it back until it touches the back plate.

![Two screws going through the back plate into the solenoid.](media/build/7-back-screws.png)

4. Two of the four slots in the back plate line up with the solenoid's holes. Put an M3 x 6 through each.
5. Press the solenoid down onto the jack screw and tighten the two screws. Don't use longer screws: they can reach the coil.
6. Push the plunger up and let go. It should travel about 7 mm and drop back.

## 7. Fit the table

![The table sliding in from the left.](media/build/8-table.png)

1. Drop the table screw (M3 x 16) head first into the pocket in the key under the table.
2. Slide the table in from the left until it stops on the upright.
3. Tighten the thumb nut onto the screw.

## 8. Put in the guide and the pin

![Cutaway: the pin dropping through the jaw and the guide.](media/build/9-guide.png)

1. Pick the tightest guide the pin falls through by its own weight. If the pin measured over 1.5 mm, start with three grooves (1.9 mm).
2. Drop the guide down through the hole in the top jaw into its seat in the table.
3. With the plunger at rest, drop the pin in, dome up. It stands on the push rod.

![The clamp screw facing the front, with a hex driver going onto it.](media/build/10-clamp.png)

4. From the front, turn the clamp screw until it stops against the pin, then about an eighth of a turn more. Forcing it can crack the coupler.
5. Push the plunger up and let go ten times. The dome should rise out of the guide and drop back each time.
   - Sticks or drops slowly: use a looser guide.
   - Wobbles at the top: use a tighter guide.

## 9. Set the pin height

The tip should rise about 1 mm above the table at the top of the stroke.
1. Hold the plunger up and measure the tip's height with the calipers' depth rod.
2. To change it, loosen the back screws half a turn and turn the jack knob. One turn is 0.5 mm. Clockwise from below raises it.
3. Press the solenoid down and retighten the back screws.

## 10. Fit the die

![The carrier with the die screw and nuts, above the top jaw.](media/build/11-carrier.png)

1. Push an M3 nut into the pocket under the carrier. Screw the M3 x 20 up through it, head down, until about 9 mm of shank shows below. Add a lock nut on top, loosely.
2. Lower the die screw into the jaw's hole and set the carrier on the jaw. Put a printed washer on each carrier screw and screw them in loosely.
3. Turn the die screw by its head until the head touches the table.
4. Hold the plunger up so the pin's tip sits in the die's hex hole. Tighten the carrier screws.
5. Lay cardstock under the die. Turn the die screw up until the strip slides under it with a little drag.
6. Hold the die's head with pliers and tighten the lock nut.

The die hole is 2.5 mm across, so dots come out about 2.5 mm wide. Standard braille dots are about 1.5 mm wide. They need an M3 set screw as the die, which has a 1.5 mm hole. Stores sell M3 set screws only up to about 12 mm long, and this carrier needs one over 20 mm. So standard-size dots need a new carrier for a short set screw.

## 11. First dot by hand

Any 12 V supply of 2 A or more works for this. Keep your fingers clear of the pin and die.

1. With the supply unplugged, connect one solenoid wire to one side of it.
2. Lay 65 lb cardstock under the die, against the fence on the right.
3. Plug in. Touch the other wire to the supply's other side for under half a second.
4. Adjust one thing at a time:
   - No dot or faint: raise the pin a quarter turn of the jack knob.
   - Torn: lower the pin a quarter turn, or polish the tip more.
   - Flat top: raise the die a quarter turn.

Wait a few seconds between taps. Holding longer only heats the coil.

## 12. Wire the electronics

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

## 13. Load the code

1. In VS Code, install the pioarduino IDE extension.
2. Open [`firmware/punch_test/`](firmware/punch_test/).
3. In the status bar, pick `esp32dev`, or `esp32-s3` for S3 boards.
4. Upload, then open the Serial Monitor.

## 14. Fire with the electronics

Lay cardstock under the die and type a command:

| Command | Does |
| --- | --- |
| `f 25` | One 25 ms pulse |
| `f 25 2` | One 25 ms pulse on solenoid 2 |
| `r 20 25 500` | 20 pulses of 25 ms, one every 500 ms |
| `w 5 40 5` | Each press of the BOOT button fires the next length: 5, 10, up to 40 ms |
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
| Pin doesn't reach the paper | Check the rod's nut is level with its end, then raise the jack. |
| Pin slides in the coupler | Tighten the clamp screw slightly. |
| Paper tears | Check the tip enters the middle of the die hole, then lower the pin a quarter turn. |
| Dots off center | Loosen the carrier screws, hold the plunger up, retighten. |
| Dots fade during a session | Tighten the carrier screws, lock nut and back screws. |
| Coupler cracks | Use the spare, and tighten the clamp gently. |
| A part splits along its layers | Reprint in plain PLA or PETG. |

## Change the model

The model is [`cad/punch_rig_030.scad`](cad/punch_rig_030.scad). After changing it, export the STLs in `print/`, rebuild `all_parts.stl`, and run `python3 tools/print_check.py` and `python3 tools/build_guide_images.py`.
