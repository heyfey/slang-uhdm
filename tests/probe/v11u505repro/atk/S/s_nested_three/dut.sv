// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: three nested modules (1ps outer, inner with literals in both))
`timescale 1ps/1fs
module top;
  module m1;
    module m2;
      logic a;
      initial if ($time > 2.5ns) a = 1;
    endmodule
    m2 u2();
    logic a;
    initial if ($time > 1.5ns) a = 1;
  endmodule
  m1 u1();
  logic a;
  initial if ($time > 3.5ns) a = 1;
endmodule
