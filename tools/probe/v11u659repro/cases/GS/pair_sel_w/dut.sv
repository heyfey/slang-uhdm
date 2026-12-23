package p;
  localparam W = 8;
  localparam U = (W)'('b??1?_????);
endpackage
module top (input logic [7:0] a, output wire [0:0] y);
  import p::*;
  for (genvar i = 0; i < 3; i++) begin : g
    assign y[0] = a inside {U};
  end
endmodule
