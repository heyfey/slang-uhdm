class U;
  typedef int T;
  static const int K = 5;
  static function T f(T a); return a + K; endfunction
endclass
module top(output int r);
  initial r = U::f(1);
endmodule
