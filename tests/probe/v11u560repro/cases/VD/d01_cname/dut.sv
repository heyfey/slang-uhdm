import "DPI-C" c_add = function int add(input int a, input int b);
module top;
  int r;
  initial r = add(1, 2);
endmodule
