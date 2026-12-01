// Every printed part of the test rig, version 030, on one plate, for slicing in any slicer.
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
// Plastic: about 45 g. Its pieces:
//   frame, table, die carrier, fence shims (2.5, 5, 10 mm),
//   2 couplers (one spare), 3 pin guides (1.7, 1.8, 1.9 mm: 1, 2 or 3 grooves),
//   2 stop sleeves (3.5 mm for use on the rubber washer, 4.5 mm without it),
//   2 carrier washers, the jack knob and the thumb nut.
// Rebuild after changing the model: export each part's STL first, then this file.
translate([18, 82.9, 0])         import("frame.stl");         // 48 x 95
translate([56 + 25, 16, 0])      import("table.stl");         // 45 x 32
translate([56 + 15, 40 + 8, 0])  import("carrier.stl");       // 30 x 16
translate([56, 64, 0])           import("shims.stl");         // 38 x 40
translate([4.9, 105 + 12, 0])    import("small_parts.stl");   // 78 x 34
