// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: one child (1ps) instantiated twice in two parents (1ns, 100ns))
`timescale 1ps/1fs
module child;
  logic a;
  initial begin
    if ($time > 1s) a = 1'b0;
    if ($time > 1ms) a = 1'b1;
    if ($time > 1.5ns) a = 1'b0;
    if ($time > 2.5ps) a = 1'b1;
    if ($time > 1ns) a = 1'b0;
    if ($time > 0.5ns) a = 1'b1;
    if ($time > 7fs) a = 1'b0;
    if ($time > 3.3ps) a = 1'b1;
    if ($time > 15ns) a = 1'b0;
    if ($time > 25ns) a = 1'b1;
  end
endmodule
`timescale 1ns/1ns
module p1;
  child c();
endmodule
`timescale 100ns/1ns
module p2;
  child c();
endmodule
