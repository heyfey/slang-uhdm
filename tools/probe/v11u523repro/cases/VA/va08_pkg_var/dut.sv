package q;
  typedef enum logic [1:0] { X0, X1, X2 } x_e;
  x_e [1:0] pv [2];
endpackage
module top(input logic [1:0] s, output logic [3:0] o);
  q::x_e [1:0] mv [2];
  assign mv[0] = {q::X1, q::X2};
  assign mv[1] = {q::X0, q::x_e'(s)};
  assign o = mv[s[0]];
endmodule
