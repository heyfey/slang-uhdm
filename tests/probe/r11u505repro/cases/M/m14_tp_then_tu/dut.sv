// § timeLitScaled505 § timeLitModuleUnit505 (r11u505: time literals under one timescale / timeunit / timeprecision combination ($time comparisons in a module))
module top;
  timeprecision 10ps;
  timeunit 100ns;
  logic a;
  initial begin
    if ($time > 1s) a = 1'b0;
    if ($time > 1ms) a = 1'b1;
    if ($time > 1us) a = 1'b0;
    if ($time > 1ns) a = 1'b1;
    if ($time > 1ps) a = 1'b0;
    if ($time > 1fs) a = 1'b1;
    if ($time > 7fs) a = 1'b0;
    if ($time > 1.5ns) a = 1'b1;
    if ($time > 2.1ms) a = 1'b0;
    if ($time > 1_000ns) a = 1'b1;
    if ($time > 1500ps) a = 1'b0;
    if ($time > 2500ps) a = 1'b1;
    if ($time > 0.5ns) a = 1'b0;
    if ($time > 9200s) a = 1'b1;
    if ($time > 3.3ps) a = 1'b0;
  end
endmodule
