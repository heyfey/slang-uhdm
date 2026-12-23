package p;
  localparam W = 8;
endpackage
module top (input logic [7:0] a, output logic [2:0] z);
  import p::*;
  for (genvar i = 0; i < 3; i++) begin : g
    localparam U = 8'('h18);
    assign z[i] = a inside {U};
  end
endmodule
