class U;
  static function int f(int a); return a * 3; endfunction
endclass
class D;
  int x = U::f(2);
  static int y = U::f(4);
endclass
module top(output int r);
  initial begin
    D d = new;
    r = d.x + D::y;
  end
endmodule
