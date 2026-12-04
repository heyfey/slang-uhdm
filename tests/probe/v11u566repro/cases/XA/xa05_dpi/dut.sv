module top;
  import "DPI-C" function int cf(input int a = 1, input int b = 2);
  int r;
  initial r = cf(, 3);
endmodule
