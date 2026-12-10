package p;
  localparam W = 8;
  localparam S = 8'b??1?_????;
  localparam U = (W)'('b??1?_????);
  localparam K = 8'd24;
endpackage
package q;
  localparam W = 8;
  localparam P = (W)'(24);
endpackage
module top (input logic [7:0] a, output logic y);
  import q::*;
  assign y = a inside {P};
endmodule
