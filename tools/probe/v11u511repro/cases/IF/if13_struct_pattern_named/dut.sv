module top;
  typedef struct packed { logic [3:0] p, q; } s2;
  s2 t; logic [3:0] y;
  always_comb if (t matches '{p: .a, q: 4'd2}) y = a; else y = 4'd0;
endmodule
