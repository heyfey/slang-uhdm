module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u x; logic [3:0] y;
  final if (x matches tagged a .v) y = v;
endmodule
