class U;
  static function int f(int a); return a + 2; endfunction
endclass
module sub #(parameter int P = 1) (output int o);
  assign o = P;
endmodule
module top(output int r, output int q);
  localparam int L = U::f(3);
  sub #(.P(U::f(5))) u0 (.o(r));
  assign q = L;
endmodule
