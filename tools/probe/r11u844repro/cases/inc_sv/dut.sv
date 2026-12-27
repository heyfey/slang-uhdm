`include "b.vh"
module top(input a, output o);
  wire bit;
  sub do(.i(a), .o(bit));
  assign o = bit;
endmodule
