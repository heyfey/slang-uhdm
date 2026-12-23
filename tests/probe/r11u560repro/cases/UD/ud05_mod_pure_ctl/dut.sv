// control: a pure DPI import inside a module
module top;
  import "DPI-C" pure function int pf(input int a, input int b);
  int r;
  initial r = pf(1, 2);
endmodule
