package pq;
  typedef logic [3:0] w_t;
endpackage
module m(a, v);
  import pq::*;
  input logic [3:0] a;
  output w_t v [2];
  assign v[0] = a; assign v[1] = ~a;
endmodule
module top(input logic [3:0] a, output pq::w_t y [2]);
  m u(.a(a), .v(y));
endmodule
