class C;
  static function int f(int a); return a + 1; endfunction
endclass
module top(input int i, output int r);
  assign r = C::f(i);
endmodule
