module top;
  import "DPI-C" pure c_x = function int x(int a);
  import "DPI-C" context c_y = function int y(int a);
  import "DPI-C" c_t = task t(input int a);
  int r;
  initial begin r = x(1) + y(2); t(r); end
endmodule
