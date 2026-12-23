module top(output int r);
  localparam bit B = type(int) == type(int);
  initial r = B;
endmodule
