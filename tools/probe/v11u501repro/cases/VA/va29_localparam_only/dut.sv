class U;
  static function int f(int a); return a + 2; endfunction
endclass
module top(output int q);
  localparam int L = U::f(3);
  assign q = L;
endmodule
