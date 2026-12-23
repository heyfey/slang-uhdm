package p;
  parameter int N = 2;
endpackage
module top import p::*; (input logic [N-1:0] i, output logic [N-1:0] o);
  assign o = i;
endmodule
