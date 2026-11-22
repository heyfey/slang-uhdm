// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: defparam with a time literal from a 1ps parent into a 1ns child)
`timescale 1ns/1ns
module child;
  parameter time P = 2ns;
  logic a;
  initial if ($time > P) a = 1;
endmodule
`timescale 1ps/1fs
module top;
  child c1();
  defparam c1.P = 7ns;
endmodule
