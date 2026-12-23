package pk;
  class K;
    static function int f(int a); return a; endfunction
  endclass
endpackage
import pk::*;
module top(input logic [15:0] x, output logic [7:0] y, output int r);
  assign y = x[K::f(3):0];
  initial r = K::f(1);
endmodule
