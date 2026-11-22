// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: child (1ns) compares $time with a parameter overridden by a 1ps parent)
`timescale 1ns/1ns
module child #(parameter time P = 2ns);
  logic a;
  initial if ($time > P) a = 1;
endmodule
`timescale 1ps/1fs
module top;
  child #(.P(5ns)) c1();
  child #(1.5ns) c2();
  child c3();
endmodule
