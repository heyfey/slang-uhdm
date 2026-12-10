package p;
  localparam W = 8;
  localparam U = 8'('h18);
endpackage
module top (input logic [7:0] a, output wire y, output logic [2:0] z);
  import p::*;
  for (genvar i = 0; i < 2; i++) begin : g
    assign z[i] = a inside {U};
  end
  assign y = 1'b0;
endmodule
