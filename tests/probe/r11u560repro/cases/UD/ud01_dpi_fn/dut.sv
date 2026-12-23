// a file-scope DPI function import called from a module
import "DPI-C" function int cf(int a);
module top;
  int r;
  initial r = cf(3);
endmodule
