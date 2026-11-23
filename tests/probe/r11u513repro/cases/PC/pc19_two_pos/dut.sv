class R #(parameter int W = 8, parameter int K = 1);
  static function int f(int a); return a + W + K; endfunction
endclass
module top(output int r);
  initial r = R#(4, 7)::f(1);
endmodule
