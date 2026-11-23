class R #(type T = int);
  static function int f(int a); T x; x = a; return x; endfunction
endclass
module top(output int r);
  initial r = R#(shortint)::f(1);
endmodule
