typedef struct packed { logic x; logic [2:0] y; } s_t;
module sub(a);
  input s_t a;
endmodule
module top;
  s_t a;
  sub u(.a(a));
endmodule
