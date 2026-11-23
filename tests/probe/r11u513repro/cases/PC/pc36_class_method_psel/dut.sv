class K;
  static function int f(int a); return a; endfunction
endclass
class D;
  logic [15:0] x; logic [7:0] y;
  function void g(); y = x[K::f(3):0]; endfunction
endclass
module top; endmodule
