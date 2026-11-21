module top(output int w);
  localparam int L = 5;
  assign w = L ^ '1;
endmodule
