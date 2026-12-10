package p;
  localparam W = 8;
  localparam U = (W)'('b1x0x_0000);
endpackage
module top (input logic [7:0] a, output logic y);
  import p::*;
  assign y = a inside {U};
endmodule
