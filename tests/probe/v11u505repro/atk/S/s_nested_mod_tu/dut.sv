// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: nested module with its own timeunit inside a 1ps module)
`timescale 1ps/1fs
module top;
  module inner;
    timeunit 10ns;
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
  inner i();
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
