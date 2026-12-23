package p;
  typedef enum logic [2:0] { A = 3'd4, B = 3'd3 } e_t;
endpackage
module top(input logic s, output logic [23:0] o);
  import p::*;
  e_t [3:0] a [2];
  assign a[0] = {A, B, A, B};
  assign a[1] = {B, A, B, s ? A : B};
  assign o = {a[1], a[0]};
endmodule
