// Every printed part of the test rig, version 033, on one plate, for slicing in any slicer.
// It fits a 180 x 180 mm bed. In Bambu Studio, right-click the plate and choose
// "Split to objects" if you want to change settings for one part.
//
// Print settings (Bambu Studio names). Each part already lies the way it must print:
// the frame on its back, so that every strike pulls along its layers. Don't rotate the parts.
//   Layer height ........ 0.2 mm (0.2 mm Standard)
//   Wall loops .......... 4
//   Top / bottom shells . 5 layers each
//   Sparse infill ....... 25 %, gyroid
//   Supports ............ off: every part prints without them
//   Brim ................ off (try "auto" only if the frame lifts at a corner)
//   Filament ............ normal PLA: the Bambu PLA Basic or Generic PLA profile as it is.
//                         Silk PLA: use the Generic PLA Silk profile. Silk is weaker between
//                         layers, so keep it hotter and slower, as that profile is.
// Plastic: about 46 g. Its 19 pieces:
//   frame, table,
//   the coupler, 4 pin guides (1.5, 1.55, 1.6, 1.65 mm: 1 to 4 grooves),
//   2 stop sleeves (3.5 mm for use on the rubber washer, 4.5 mm without it),
//   2 washers (1 mm, back screws), the jack knob,
//   4 die clips (14, 16, 18 for the screw head; 10 for a die cap) and 3 printed die caps.
// Rebuild after changing the model: export each part's STL first, then this file.
// tools/print_check.py fails if any two pieces touch. The fence shims (shims.stl) are left off for now.
translate([18, 82.9, 0])         import("frame.stl");         // 48 x 95
translate([56 + 25, 16, 0])      import("table.stl");         // 45 x 32
translate([6, 107 + 12.5, 0])    import("small_parts.stl");   // 59 x 35
translate([74.8, 69.3, 0])       import("die_parts.stl");     // 50 x 31
