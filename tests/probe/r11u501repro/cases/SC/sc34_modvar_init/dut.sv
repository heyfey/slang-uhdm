class C;
  static function int f(int a); return a + 1; endfunction
endclass
module top(output int r);
  int v = C::f(2);
  assign r = v;
endmodule
