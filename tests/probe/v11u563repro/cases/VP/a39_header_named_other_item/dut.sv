package pex;
  let sum2(x, y) = x + y;
  localparam int K = 1;
endpackage
module top import pex::sum2; (input logic [3:0] a, b, output logic [4:0] o);
  assign o = sum2(a, b);
endmodule
