module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u t; logic [3:0] y; logic [3:0] v;
  assign y = t matches tagged a .v ? v : 4'd0;
endmodule
