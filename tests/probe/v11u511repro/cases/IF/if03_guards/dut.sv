module top;
  typedef struct packed { logic [3:0] p, q, r; } s3;
  typedef union tagged packed { s3 a; logic [11:0] b; void n; } u;
  u t; logic [3:0] y; logic c1, c2, c3;
  always_comb if (t matches tagged a .v &&& c1 &&& (c2) &&& c3 &&& y > 4'd1) y = v.p; else y = 4'd0;
endmodule
