module top;
  typedef union packed { logic [3:0] a; logic [3:0] b; } u;
  u x;
  wire y = x == 4'd3 ? 1'b1 : 1'b0;
endmodule
