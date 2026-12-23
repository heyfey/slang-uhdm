class Outer;
  class Inner;
    static function int f(int a); return a + 3; endfunction
  endclass
  static function int g(int a); return a - 1; endfunction
endclass
module top(output int r, output int q);
  initial begin
    r = Outer::Inner::f(2);
    q = Outer::g(2);
  end
endmodule
