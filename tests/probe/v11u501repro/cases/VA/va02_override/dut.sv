class Base;
  static function int f(int a); return a; endfunction
endclass
class Der extends Base;
  static function int f(int a); return a * 2; endfunction
endclass
module top(output int r, output int q);
  initial begin
    r = Der::f(3);
    q = Base::f(5);
  end
endmodule
