module top;
  typedef union tagged packed { logic [3:0] p; logic [3:0] q; } in_t;
  typedef union tagged packed { in_t a; logic [3:0] b; } u;
  u t; logic [3:0] y;
  always_comb if (t matches tagged a tagged q .v) y = v; else y = 4'd0;
endmodule
