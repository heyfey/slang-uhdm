module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u t; logic [3:0] y, v;
  always_comb y = t matches tagged a .v ? v : v;
endmodule
