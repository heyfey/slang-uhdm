package p;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t a_t;
endpackage
module m;
  p::a_t [1:0] x;
  p::s_t [1:0] y;
  assign x = 16'h1234; assign y = x;
endmodule
module top; m i1(); m i2(); endmodule
