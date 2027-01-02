module top(input a, output b);
  int x;
  assign x = a;
  assign b = x[0];
endmodule
