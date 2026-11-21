class C;
  static function int f(int a); return a + 1; endfunction
endclass
class D;
  int p = 3;
  function int g(); return C::f(p); endfunction
endclass
module top(output int r);
  initial begin D d = new; r = d.g(); end
endmodule
