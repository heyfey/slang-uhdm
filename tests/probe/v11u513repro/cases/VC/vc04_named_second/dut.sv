class R #(parameter int A = 1, parameter int B = 2);
  static function int f(int a); return a + A + B; endfunction
endclass
module top(output int r);
  initial r = R#(.B(5))::f(1);
endmodule
