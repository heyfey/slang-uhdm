package p;
  parameter int W = 4;
endpackage
module m import p::*; #(parameter int Q = 1) (input logic s, input logic j, input logic c, input logic [3:0] d, output logic [15:0] o);
  typedef struct packed {logic v; logic [1:0][7:0] k;} e_t;
  e_t [1:0] w;
  always_comb begin
    w = '0;
    w[s].k[j][c*W +: W] = d;
  end
  assign o = w[0].k;
endmodule
module top(input logic s, j, c, input logic [3:0] d, output logic [15:0] o1, o2);
  m u1(s, j, c, d, o1);
  m #(.Q(2)) u2(s, j, c, d, o2);
endmodule
