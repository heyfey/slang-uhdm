class C;
  static function int f(int a); return a + 1; endfunction
endclass
module top(output int r);
  class C;
    static function int f(int a); return a + 2; endfunction
  endclass
  initial r = C::f(3);
endmodule
