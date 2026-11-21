class C;
  static function int f(int a); return a + 1; endfunction
endclass
module top(output int r);
  function automatic int h(int x);
    int y = C::f(x);
    return y;
  endfunction
  initial r = h(2);
endmodule
