class R #(parameter int W = 8);
  static function int f(int a); return a + W; endfunction
endclass
module top(output int r);
  function automatic int g(int b); return R#(2)::f(b); endfunction
  initial r = g(1);
endmodule
