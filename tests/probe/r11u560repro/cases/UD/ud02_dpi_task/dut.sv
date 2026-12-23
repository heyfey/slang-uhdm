// a file-scope DPI task import called from a module
import "DPI-C" context task ct(input int a);
module top;
  initial ct(3);
endmodule
