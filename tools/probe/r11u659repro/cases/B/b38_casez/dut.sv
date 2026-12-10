package p;
  localparam W = 8;
  localparam U = (W)'('b??1?_????);
endpackage
module top (input logic [7:0] a, output logic y);
  import p::*;
  always_comb casez (a) U: y = 1; default: y = 0; endcase
endmodule
