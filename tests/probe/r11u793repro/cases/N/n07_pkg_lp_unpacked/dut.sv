package p;
localparam D = 16;
endpackage
module m(input clk);
  import p::*;
  logic [7:0] q[D];
endmodule
