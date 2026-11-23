class K;
  static function int f(int a); return a; endfunction
endclass
class H;
  logic [K::f(3):0] m;
endclass
module top(output int r);
  initial begin H h = new; h.m = '1; r = h.m; end
endmodule
