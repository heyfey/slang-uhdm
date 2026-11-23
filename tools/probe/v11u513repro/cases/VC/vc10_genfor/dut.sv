class R #(parameter int W = 8);
  static function int f(int a); return a + W; endfunction
endclass
module top(output int r [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign r[i] = R#(2)::f(i);
  end
endmodule
