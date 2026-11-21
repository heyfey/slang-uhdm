class C;
  static function int f(int x, int y); return x - y; endfunction
endclass
module top(input int a, input int b, output int r);
  assign r = C::f(.y(b), .x(a));
endmodule
