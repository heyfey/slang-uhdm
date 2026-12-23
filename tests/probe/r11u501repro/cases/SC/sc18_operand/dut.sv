class C;
  static function int f(int a); return a + 1; endfunction
endclass
module top(output int r);
  int x;
  initial begin x = 2; r = C::f(x) * 3; end
endmodule
