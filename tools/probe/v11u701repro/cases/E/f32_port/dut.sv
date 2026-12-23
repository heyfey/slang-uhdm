package pq;
  typedef logic [3:0] w_t;
endpackage
module m import pq::*; (input logic [3:0] a,
  output w_t v [2]);
  assign v[0] = a; assign v[1] = ~a;
endmodule
module top(input logic [3:0] a);
  m u(.a(a));
endmodule
