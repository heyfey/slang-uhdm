package p;
  typedef enum logic [2:0] { A = 3'd4, B = 3'd3 } e_t;
endpackage
module top(input logic s, output logic [5:0] o);
  import p::*;
  p::e_t a [2];
  assign a[0] = A;
  assign a[1] = s ? A : B;
  assign o = {a[1], a[0]};
endmodule
