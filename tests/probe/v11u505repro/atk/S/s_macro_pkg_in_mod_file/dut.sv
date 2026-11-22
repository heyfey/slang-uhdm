// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: a package written by a macro, then a 1ps module)
`timescale 1ps/1fs
`define PKG package pk; function automatic time f(); return 2.5ns; endfunction endpackage
`PKG
module top;
  logic a;
  initial if (pk::f() > 1.5ns) a = 1;
endmodule
