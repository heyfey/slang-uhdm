package pq;
  typedef logic [3:0] w_t;
endpackage
module m import pq::*; (input logic [3:0] a, output logic [3:0] y);
  w_t v [2][2][2];
  assign v[0][0][0] = a; assign v[1][1][1] = ~a; assign y = v[0][0][0] ^ v[1][1][1];
endmodule
module top(input logic [3:0] a, output logic [3:0] y);
  m u(.a(a), .y(y));
endmodule
