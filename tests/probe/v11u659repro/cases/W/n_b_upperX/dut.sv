package p;
  localparam W = 8;
  localparam U = (W)'('b1X0X_1X0X);
endpackage
module top (input logic [7:0] a, output logic y);
  import p::*;
  assign y = a == 8'd0;
endmodule
