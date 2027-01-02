typedef struct packed { logic [1:0] a; logic b; } t_t;
module t(input [3:0] a, output o);
  s u(.x(a), .o(o));
endmodule
module s(input t_t x, output o);
  assign o = ^x;
endmodule
