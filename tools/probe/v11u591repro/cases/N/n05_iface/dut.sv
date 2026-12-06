`timescale 1ns/1ps
interface ifc;
  wire time w = 9ns;
endinterface
module dut(output wire [63:0] o);
  ifc i();
  assign o = i.w;
endmodule
