module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u x; logic [1:0] y; logic e;
  assign y = {e, (x matches tagged a 4'd3 ? 1'b1 : 1'b0)};
endmodule
