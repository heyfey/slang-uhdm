module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u t; logic [7:0] y;
  always_comb y = t matches tagged a .v ? {4'd0, v} : (t matches tagged b .w ? w : 8'd1);
endmodule
