package p;
  localparam W = 8;
  localparam U = 8'('h18);
endpackage
module top (input logic [7:0] a, output logic y);
  if (1) begin : g
    import p::*;
    assign y = a == U;
  end
endmodule
