class R #(parameter int W = 8);
  static function int f(int a); return a + W; endfunction
endclass
module top(output int r, output int s, output int t);
  initial begin r = R#(4)::f(1); s = R#(4)::f(2); t = R#()::f(3); end
endmodule
