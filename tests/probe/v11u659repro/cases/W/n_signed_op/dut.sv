package p;
  localparam W = 8;
  localparam U = (W)'(8'sb??1?_????);
endpackage
module top (input logic [7:0] a, output logic y);
  import p::*;
  assign y = a == 8'd0;
endmodule
