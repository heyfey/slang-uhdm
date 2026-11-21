class C;
  static function int f(int a); return a + 1; endfunction
endclass
typedef C A;
module top(output int r);
  initial r = A::f(3);
endmodule
