module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u x; logic y;
  assign y = x matches tagged a .v &&& v > 4'd2 ? 1'b1 : 1'b0;
endmodule
