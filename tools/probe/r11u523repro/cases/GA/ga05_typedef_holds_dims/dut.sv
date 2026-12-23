package p;
  typedef enum logic [2:0] { A = 3'd4, B = 3'd3 } e_t;
  typedef e_t [1:0] ea_t;
endpackage
module top(input logic s, output logic [11:0] o);
  import p::*;
  ea_t a [2];
  assign a[0] = {A, B};
  assign a[1] = {B, s ? A : B};
  assign o = {a[1], a[0]};
endmodule
