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
    super.new(1);
    begin int t; t = r; x = t; end
  endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
