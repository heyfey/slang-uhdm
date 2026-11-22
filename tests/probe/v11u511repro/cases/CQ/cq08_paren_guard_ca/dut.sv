module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u t; logic [3:0] y;
  assign y = t matches tagged a .v &&& (v > 4'd2) &&& (v < 4'd9) ? v : 4'd0;
endmodule
