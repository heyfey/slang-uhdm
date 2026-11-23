class R #(type T = int, parameter int W = 4);
  static function int f(int a); T t; t = a; return t + W; endfunction
endclass
module top(output int r);
  initial r = R#(shortint, 6)::f(1);
endmodule
