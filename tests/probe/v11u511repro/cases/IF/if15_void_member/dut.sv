module top;
  typedef union tagged packed { logic [3:0] a; void n; } u;
  u t; logic y;
  always_comb if (t matches tagged n) y = 1'b1; else y = 1'b0;
endmodule
