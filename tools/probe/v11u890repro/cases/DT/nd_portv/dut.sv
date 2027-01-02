module top(input a, input [3:0] d, output b);
  wire #d w = a;
  assign b = w;
endmodule
