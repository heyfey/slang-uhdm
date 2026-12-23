class A;
  static function int f(int a); return a + 1; endfunction
endclass
class B;
  static function int f(int a); return a + 2; endfunction
endclass
module top(output int r, output int q);
  initial begin r = A::f(1); q = B::f(1); end
endmodule
