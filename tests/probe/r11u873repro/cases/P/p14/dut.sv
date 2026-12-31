typedef struct packed { logic x; logic [2:0] y; } s_t;
module sub(a);
  output s_t a;
  always_comb a.x = 1'b0;
endmodule
module top;
  s_t a;
  sub u(.a(a));
endmodule
