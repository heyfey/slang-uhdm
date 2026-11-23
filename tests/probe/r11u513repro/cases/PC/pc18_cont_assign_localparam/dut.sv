class C;
  localparam int K = 3;
  static function int f(int a); return a + K; endfunction
endclass
module top(input int i, output int r);
  assign r = C::f(i);
endmodule
