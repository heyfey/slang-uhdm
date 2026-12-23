package p;
  class C;
    static function int f(int a); return a * 2; endfunction
  endclass
endpackage
module top(output int r);
  initial r = p::C::f(3);
endmodule
