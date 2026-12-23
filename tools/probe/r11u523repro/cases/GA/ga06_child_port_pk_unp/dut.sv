package p;
  typedef enum logic [2:0] { A = 3'd4, B = 3'd3 } e_t;
endpackage
module leaf(input logic s, output p::e_t [1:0] o [2]);
  assign o[0] = {p::A, p::B};
  assign o[1] = {p::B, s ? p::A : p::B};
endmodule
module top(input logic s, output logic [11:0] w);
  p::e_t [1:0] a [2];
  leaf u (.s(s), .o(a));
  assign w = {a[1], a[0]};
endmodule
