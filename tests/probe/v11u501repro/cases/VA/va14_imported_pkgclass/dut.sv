package p;
  class C;
    static function int f(int a); return a + 9; endfunction
  endclass
endpackage
module top(output int r);
  import p::*;
  initial r = C::f(1);
endmodule
