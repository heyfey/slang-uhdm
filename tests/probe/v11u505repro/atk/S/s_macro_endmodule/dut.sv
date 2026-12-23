// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: a 1ps module whose endmodule comes from a macro)
`timescale 1ps/1fs
`define END endmodule
module top;
  logic a;
  initial if ($time > 1.5ns) a = 1;
`END
