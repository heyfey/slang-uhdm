import "DPI-C" pure c_sq = function int sq(int a);
import "DPI-C" context c_tk = task tk(output int o);
module top;
  int r;
  initial begin r = sq(3); tk(r); end
endmodule
