package pq;
  typedef logic [3:0] w_t;
endpackage
module m import pq::*; (input logic [3:0] a, output w_t v [2]);
  always_comb begin v[0] = a; v[1] = ~a; end
endmodule
module top(input logic [3:0] a, output pq::w_t y [2]);
  m u(.a(a), .v(y));
endmodule
