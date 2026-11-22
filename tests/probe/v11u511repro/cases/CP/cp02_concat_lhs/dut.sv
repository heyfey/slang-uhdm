module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u x; logic y1, y2;
  assign {y1, y2} = x matches tagged a 4'd3 ? 2'b10 : 2'b01;
endmodule
