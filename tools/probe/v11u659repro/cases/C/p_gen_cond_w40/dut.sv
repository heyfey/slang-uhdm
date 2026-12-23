package p;
  localparam W = 8;
  localparam W40 = 40;
  localparam U = 40'(24);
endpackage
module top (input logic [7:0] a, output logic y);
  import p::*;
  if (U == 24) begin : g
    assign y = 1'b1;
  end else begin : h
    assign y = 1'b0;
  end
endmodule
