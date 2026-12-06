class H;
  int q;
endclass
class B;
  int r;
  function new(int a = 0); r = a; endfunction
  static function int g(int v); return v + 1; endfunction
endclass
class D extends B;
  int x, y;
  H h;
  function new();
    if (r > 0) x = 1;
    y = 2;
  endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
