class K;
  static function int f(int a); return a; endfunction
endclass
module top(output int r);
  int m [K::f(2)];
  initial begin m[0] = 1; r = m[0]; end
endmodule
