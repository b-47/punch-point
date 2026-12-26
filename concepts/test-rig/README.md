# Braille punch test rig

Embosses one braille dot at a time, to test force, settings and speed before we build the full embosser.

![Cutaway of the rig: the plunger rises, and the pin pushes the paper up into the die.](media/strike.gif)

- [Build guide](https://b-47.github.io/punch-point/concepts/test-rig/build-guide.html)
- [Design notes](design-notes.md)
- [Test plan](test-plan.md)
- [3D viewer](https://b-47.github.io/punch-point/concepts/test-rig/viewer/)

## Files

| File | What it is |
| --- | --- |
| `print/all_parts.stl` | Every printed part on one plate, for any slicer |
| `print/reprint_033.stl` | Only the parts that changed since version 031 |
| `print/die_parts.stl` | Only the die parts, for a rig with version 032's table and guides |
| `print/v033_*_coreone.3mf` | The same parts, sliced for a Prusa Core One |
| `cad/punch_rig_033.scad` | The model, in OpenSCAD. Older versions are in `cad/iterations/`. |
| `firmware/punch_test/` | ESP32 code that fires the solenoid |
| `test-log.csv` | Blank sheet for results |
