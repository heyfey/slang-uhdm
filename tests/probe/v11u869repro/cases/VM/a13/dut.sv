module top(output int z);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  s_t s;
  assign z = s.a matches 4'd5 ? 0 : 2;
endmodule
