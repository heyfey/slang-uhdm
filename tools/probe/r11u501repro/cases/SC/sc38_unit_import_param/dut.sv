package p;
  parameter int K = 4;
endpackage
import p::*;
class C;
  static function int f(int a); return a + 1; endfunction
endclass
module top(output int r);
  initial r = C::f(1);
endmodule
