module top(input a, output b);
  wire #1.5 w = a;
  assign b = w;
endmodule
