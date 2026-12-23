module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  localparam u P = tagged a 4'd4;
  localparam int Q = P matches tagged a .v ? 1 : 2;
  int y;
  initial y = Q;
endmodule
