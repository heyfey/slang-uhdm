class C;
  static function int f(int a); return a + 1; endfunction
endclass
package p;
  function int g(int x); return C::f(x); endfunction
endpackage
module top(output int r);
  initial r = p::g(2);
endmodule
