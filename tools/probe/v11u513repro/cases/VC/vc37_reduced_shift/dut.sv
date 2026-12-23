class R #(parameter int W = 8);
  static function int f(int a); return a + W; endfunction
endclass
module top(output int r);
  initial r = R#((1 << 3) - 1)::f(1);
endmodule
