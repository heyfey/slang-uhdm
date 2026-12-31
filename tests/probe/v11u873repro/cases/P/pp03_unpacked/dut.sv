typedef struct packed { logic x; logic [2:0] y; } s_t;
module sub(a);
  input s_t a [1:0];
endmodule
module top;
  s_t a [1:0];
  sub u(.a(a));
endmodule
