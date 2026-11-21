class Outer;
  static function int g(int a); return a - 1; endfunction
  class Inner;
    static function int f(int a); return Outer::g(a) + 3; endfunction
  endclass
endclass
module top(output int r);
  initial r = Outer::Inner::f(2);
endmodule
