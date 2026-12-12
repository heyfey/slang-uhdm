package p;
  parameter int W = 4;
endpackage
module top import p::*; (input logic s, input logic j, input logic c, input logic [16:0] d, output logic [3:0] o);
  typedef struct packed {logic v; logic [1:0][7:0] k;} e_t;
  e_t [1:0] w;
  assign w = {d, d};
  always_comb o = w[s].k[j][c*W +: W];
endmodule
