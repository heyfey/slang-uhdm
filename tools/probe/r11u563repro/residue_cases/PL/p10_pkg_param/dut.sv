package pex;
  localparam logic [3:0] K = 4'd3;
  let addk(x) = x + K;
endpackage
module top(input logic [3:0] a, output logic [4:0] o);
  import pex::*;
  assign o = addk(a);
endmodule
