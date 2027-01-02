typedef struct packed { logic [1:0] a; logic b; } t_t;
module t(input t_t x, output o);
  assign o = ^x;
endmodule
