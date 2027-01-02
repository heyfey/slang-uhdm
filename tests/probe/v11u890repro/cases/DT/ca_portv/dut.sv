module top(input a, input [3:0] d, output b);
  assign #d b = a;
endmodule
