module top (input logic [19:0] i, output logic y);
  localparam W = 20;
  localparam M = W'('h0_0???);
  assign y = (i ==? M);
endmodule
