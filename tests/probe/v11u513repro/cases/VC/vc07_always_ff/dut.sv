class R #(parameter int W = 8);
  static function int f(int a); return a + W; endfunction
endclass
module top(input logic clk, output int r);
  always_ff @(posedge clk) r <= R#(2)::f(r);
endmodule
