package p;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } d_t;
endpackage
module top;
  import p::*;
  typedef struct packed { logic [1:0] a; logic [1:0] b; } d_t;
  d_t x;
  p::d_t y;
  assign x = 4'h3; assign y = 8'h12;
endmodule
