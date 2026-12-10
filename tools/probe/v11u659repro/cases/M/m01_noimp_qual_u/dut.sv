package p;
  localparam W = 8;
  localparam U = 8'('h18);
endpackage
module top (input logic [7:0] a, output logic y);
  assign y = a == p::U;
endmodule
