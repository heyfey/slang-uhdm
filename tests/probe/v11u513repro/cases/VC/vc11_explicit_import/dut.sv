package p;
  parameter int K = 4;
endpackage
import p::K;
class R;
  static function int f(int a); return a + K; endfunction
endclass
module top(output int r);
  initial r = R::f(1);
endmodule
