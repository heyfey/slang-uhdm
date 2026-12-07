module top;
  typedef struct packed { logic [3:0] a; } fwd_t;
  fwd_t x;
  typedef fwd_t fa_t;
  fa_t y;
  assign x = 4'h1; assign y = x;
endmodule
