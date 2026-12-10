package p;
  localparam W = 8;
  localparam U = (W)'('b1?1?_1?1?_1?1?);
endpackage
module top (input logic [7:0] a, output logic y);
  import p::*;
  assign y = a == 8'd0;
endmodule
