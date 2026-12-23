class U;
  static function int f(int a); return a + 100; endfunction
endclass
package p;
  class K;
    static function int g(int a); return U::f(a); endfunction
  endclass
  function automatic int h(int a); return U::f(a + 1); endfunction
endpackage
module top(output int r, output int q);
  initial begin
    r = p::K::g(1);
    q = p::h(1);
  end
endmodule
