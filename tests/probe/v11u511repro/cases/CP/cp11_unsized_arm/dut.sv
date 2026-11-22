module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u x; logic [3:0] y;
  assign y[1:0] = x matches tagged a 4'd3 ? '1 : '0;
endmodule
