class K;
  static function int f(int a); return a; endfunction
endclass
module top(output int r);
  logic [K::f(3):0] v;
  initial begin v = '1; r = v; end
endmodule
