typedef struct packed { logic x; logic [2:0] y; } s_t;
module sub(a);
  output int a;
  initial a = 3;
endmodule
module top;
  int a;
  sub u(.a(a));
endmodule
