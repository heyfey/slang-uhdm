class R #(parameter int W = 8);
  static function int f(int a); return a + W; endfunction
endclass
typedef R#(5) R5;
module top(output int r);
  initial r = R5::f(1);
endmodule
