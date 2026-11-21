class U;
  static function int f(int a = 4, int b = 6); return a + b; endfunction
endclass
module top(output int r, output int q);
  initial begin
    r = U::f();
    q = U::f(1);
  end
endmodule
