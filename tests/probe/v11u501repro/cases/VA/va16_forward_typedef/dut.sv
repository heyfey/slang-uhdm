typedef class Fw;
module top(output int r);
  initial r = Fw::f(2);
endmodule
class Fw;
  static function int f(int a); return a + 11; endfunction
endclass
