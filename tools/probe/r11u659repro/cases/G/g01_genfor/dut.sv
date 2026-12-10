package p;
  localparam W = 8;
  localparam S = 8'b??1?_????;
  localparam U = (W)'('b??1?_????);
endpackage
module top (input logic [7:0] a, output logic [2:0] y, output logic [2:0] z);
  import p::*;
  for (genvar i = 0; i < 3; i++) begin : g
    assign y[i] = a inside {U};
    assign z[i] = a inside {S};
  end
endmodule
