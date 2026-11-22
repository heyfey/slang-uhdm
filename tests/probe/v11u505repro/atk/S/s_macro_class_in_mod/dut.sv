// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: a class written by a macro inside a 1ps module, and the module text around it)
`timescale 1ps/1fs
`define CLS class C; function time f(); return 2.5ns; endfunction endclass
module top;
  `CLS
  logic a;
  initial if ($time > 1.5ns) a = 1;
endmodule
