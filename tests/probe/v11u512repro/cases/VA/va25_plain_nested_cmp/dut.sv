module top();
  int a, b;
  initial b = ((a = 4) + (a += 1));
endmodule
