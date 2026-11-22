module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u t; logic [3:0] y; logic c1, c2, c3;
  assign y = t matches tagged a .v &&& c1 &&& c2 &&& c3 ? v : 4'd0;
endmodule
