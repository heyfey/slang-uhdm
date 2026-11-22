// § timeLitScaled505 § timeLitModuleUnit505 (r11u505: which scope scales a time literal (module, interface, package, program, class, function, task, generate, macro, include))
`timescale 1ps/1fs
`define DLY 7ns
`define CMP(t) ($time > t)
package pk;
  `include "cls.svh"
endpackage
module top;
  logic a;
  initial begin
    if ($time > `DLY) a = 1'b0;
    if (`CMP(9ns)) a = 1'b1;
`include "body.svh"
  end
  pk::C c = new;
endmodule
