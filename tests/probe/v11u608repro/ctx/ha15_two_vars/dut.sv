module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t a_t;
  a_t [1:0] x;
  s_t [1:0] y;
  a_t [3:0] z;
  assign x = 16'h1234; assign y = x; assign z = 32'h0;
endmodule
