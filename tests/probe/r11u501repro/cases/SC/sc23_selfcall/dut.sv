class C;
  static function int f(int a); return a + 1; endfunction
  static function int g(int b); return C::f(b) * 2; endfunction
endclass
module top(output int r);
  initial r = C::g(1);
endmodule
