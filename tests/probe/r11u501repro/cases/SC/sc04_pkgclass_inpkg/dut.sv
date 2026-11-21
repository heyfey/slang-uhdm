package p;
  class C;
    static function int f(int a); return a * 2; endfunction
  endclass
  function int g(int x); return C::f(x); endfunction
endpackage
module top(output int r);
  initial r = p::g(3);
endmodule
