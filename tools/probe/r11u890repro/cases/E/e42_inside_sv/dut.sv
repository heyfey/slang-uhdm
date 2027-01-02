module top(input [1:0] a, output b);
  assign b = a inside {2'd1, 2'd2};
endmodule
