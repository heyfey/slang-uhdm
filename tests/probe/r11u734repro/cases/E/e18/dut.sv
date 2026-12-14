package p;
  parameter int unsigned W = 33;
  parameter int N = 2;
endpackage
module top import p::*; (output logic [33:0] o);
  localparam logic [W:0] P [N] = '{34'h1, 34'h2};
  assign o = P[0];
endmodule
