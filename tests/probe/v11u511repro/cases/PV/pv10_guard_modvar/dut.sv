module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u t; logic [3:0] y, w;
  always_comb if (t matches tagged a .v &&& w > v) y = v; else y = w;
endmodule
