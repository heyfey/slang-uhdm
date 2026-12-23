class R #(parameter int W = 8);
  static function int f(int a); return a + W; endfunction
endclass
module top(input logic s, output int r);
  assign r = s ? R#(1)::f(1) : R#(2)::f(2);
endmodule
