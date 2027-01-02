module top(input a, input [3:0] d, output b);
  bufif1 #d g (b, a, a);
endmodule
