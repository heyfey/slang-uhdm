// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: package function imported into a 1ps module, called and compared)
`timescale 1ps/1fs
package pk;
  function automatic time f(); return 1.5ns; endfunction
  parameter time PT = 3ns;
endpackage
module top;
  import pk::*;
  logic a;
  initial begin
    if (f() > 2ns) a = 1;
    if ($time > PT + 1ns) a = 0;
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
