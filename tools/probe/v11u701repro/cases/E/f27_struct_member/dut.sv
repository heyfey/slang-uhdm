package pq;
  typedef logic [3:0] w_t;
endpackage
module m import pq::*; (input logic [3:0] a, output logic [3:0] y);
  typedef struct { w_t f [2]; } s_t;
  s_t s;
  assign s.f[0] = a; assign s.f[1] = ~a;
  assign y = s.f[0] ^ s.f[1];
endmodule
module top(input logic [3:0] a, output logic [3:0] y);
  m u(.a(a), .y(y));
endmodule
