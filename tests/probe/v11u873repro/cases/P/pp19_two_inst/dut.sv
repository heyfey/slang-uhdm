typedef struct packed { logic x; logic [2:0] y; } s_t;
module sub(a);
  input s_t [1:0] a;
endmodule
module top;
  s_t [1:0] a, b;
  sub u1(.a(a));
  sub u2(.a(b));
endmodule
