class R #(parameter int W = 8);
  static function int f(int a); return a + W; endfunction
endclass
module top #(parameter int P = 6) (output int r);
  initial r = R#(P)::f(1);
endmodule
