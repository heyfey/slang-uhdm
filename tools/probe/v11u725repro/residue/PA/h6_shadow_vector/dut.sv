package p;
  parameter logic [7:0] W = 8'h5;
  parameter logic [7:0] V = 8'h9;
endpackage
module dut import p::*; #(parameter logic [7:0] W = p::V) (output [7:0] o);
  assign o = W;
endmodule
module top (output [7:0] o1, o2);
  dut u1 (.o(o1));
  dut u2 (.o(o2));
endmodule
