class C;
  static function int g(int a = 1, int b = 2); return a + b; endfunction
endclass
module top;
  int x;
  initial x = C::g(, 3);
endmodule
