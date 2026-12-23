class U;
  static function int f(int a); return a + 2; endfunction
endclass
module top #(parameter int P = U::f(1)) (output int q);
  assign q = P;
endmodule
