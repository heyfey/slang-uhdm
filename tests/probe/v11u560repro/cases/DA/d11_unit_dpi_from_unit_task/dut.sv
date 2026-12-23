import "DPI-C" context task ct(input int a, output int b);
import "DPI-C" pure function int pf(input int a);
task automatic ut(input int a, output int b);
  ct(pf(a), b);
endtask
module top;
  int b;
  initial ut(1, b);
endmodule
