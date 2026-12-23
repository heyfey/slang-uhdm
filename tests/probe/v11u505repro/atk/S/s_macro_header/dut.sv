// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: a 1ps module whose header comes from a macro)
`timescale 1ps/1fs
`define HDR(n) module n;
`HDR(top)
  logic a;
  initial if ($time > 1.5ns) a = 1;
endmodule
