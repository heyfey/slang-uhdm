module top(input a, input [3:0] d, output b);
  buf #d g (b, a);
endmodule
