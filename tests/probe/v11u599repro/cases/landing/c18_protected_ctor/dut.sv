class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D extends B;
  int x, y;
  protected function new();
    x = 1;
    y = 2;
  endfunction
  static function D create();
    D d = new;
    return d;
  endfunction
endclass
module top;
  D o;
  initial o = D::create();
endmodule
