// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: a module whose whole text comes from a macro, under 1ps)
`timescale 1ps/1fs
`define MK(n) module n; logic a; initial begin if ($time > 2.5ns) a = 1; if ($time > 1.5ns) a = 0; end endmodule
`MK(top)
