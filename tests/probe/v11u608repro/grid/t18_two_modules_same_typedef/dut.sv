module a;
  typedef struct packed { logic [3:0] x; } s_t;
  s_t v; assign v = 4'h1;
endmodule
module b;
  typedef struct packed { logic [5:0] x; } s_t;
  s_t v; assign v = 6'h1;
endmodule
module top;
  a ia(); b ib(); a ia2();
endmodule
