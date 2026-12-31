typedef struct packed { logic x; logic [2:0] y; } s_t;
module sub(a);
  output var s_t [1:0] a;
  always_comb a[0].x = 1'b0;
endmodule
module top;
  s_t [1:0] a;
  sub u(.a(a));
endmodule
