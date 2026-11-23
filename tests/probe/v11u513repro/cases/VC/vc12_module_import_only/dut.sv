package p;
  parameter int K = 4;
endpackage
class R;
  static function int f(int a); return a; endfunction
endclass
module top(output int r);
  import p::*;
  initial r = R::f(K);
endmodule
