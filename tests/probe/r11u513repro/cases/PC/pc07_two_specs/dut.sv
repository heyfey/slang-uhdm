class R #(parameter int W = 8);
  static function int f(int a); return a + W; endfunction
endclass
module top(output int r, output int q);
  initial r = R#(4)::f(1);
  initial q = R#(16)::f(2);
endmodule
