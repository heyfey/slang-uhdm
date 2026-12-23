class C;
  static function int f(int a); return a + 1; endfunction
endclass
class D;
  function int g(int x); return C::f(x) + 1; endfunction
endclass
module top(output int r);
  initial begin D d = new; r = d.g(2); end
endmodule
