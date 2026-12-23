class R #(parameter int W = 8);
  static function int f(int a); return a + W; endfunction
endclass
class U;
  static function int g(int a); return R#(4)::f(a) + R#()::f(a); endfunction
endclass
module top(output int r);
  initial r = U::g(1);
endmodule
