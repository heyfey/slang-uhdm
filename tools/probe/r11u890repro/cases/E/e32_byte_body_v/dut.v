module top(input a, output b);
  byte x;
  assign x = a;
  assign b = x[0];
endmodule
