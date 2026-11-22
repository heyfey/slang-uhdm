module top;
  typedef struct packed { logic [3:0] p, q; } s2;
  typedef union tagged packed { s2 a; logic [7:0] b; } u;
  u t; logic [3:0] y;
  always_comb if (t matches tagged a .s) y = s.q ^ s.p; else y = 4'd0;
endmodule
