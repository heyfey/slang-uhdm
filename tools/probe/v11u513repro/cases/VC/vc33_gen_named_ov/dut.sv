class R #(parameter int A = 1, parameter int B = 2);
  static function int f(int a); return a + A + B; endfunction
endclass
module top(output int r [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign r[i] = R#(.B(7))::f(i);
  end
endmodule
