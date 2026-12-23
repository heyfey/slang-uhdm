class D;
  function int m(int a = 1, int b = 2); return a + b; endfunction
endclass
class C;
  D d;
  function new(int a = 0, int b = 1); d = new; endfunction
  function int run(); return d.m(, 5) + this.d.m(, 6); endfunction
  static function int sf(int a = 1, int b = 2); return a + b; endfunction
endclass
module top;
  C c;
  int r;
  initial begin
    c = new(, 7);
    r = c.run() + C::sf(, 1) + c.d.m(, 2);
  end
endmodule
