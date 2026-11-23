class C;
  localparam int K = 3;
  static function int f(int a); return a + K; endfunction
endclass
module top(output int r);
  initial r = C::f(1);
endmodule
