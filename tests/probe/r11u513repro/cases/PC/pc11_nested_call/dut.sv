class C;
  localparam int K = 3;
  static function int g(int a); return a + K; endfunction
  static function int f(int a); return g(a) * 2; endfunction
endclass
module top(output int r);
  initial r = C::f(1);
endmodule
