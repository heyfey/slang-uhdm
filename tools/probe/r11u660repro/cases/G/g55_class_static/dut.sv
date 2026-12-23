class C;
  static function int f(int a, int b); return a + b; endfunction
endclass
module top(output int o);
  assign o = C::f(1, 3);
endmodule
