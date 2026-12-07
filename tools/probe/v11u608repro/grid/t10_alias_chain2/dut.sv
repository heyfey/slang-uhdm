package p;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t s2_t;
  typedef s2_t s3_t;
endpackage
module top;
  import p::*;
  s3_t x;
  s2_t y;
  s_t z;
  assign x = 8'h1; assign y = x; assign z = y;
endmodule
