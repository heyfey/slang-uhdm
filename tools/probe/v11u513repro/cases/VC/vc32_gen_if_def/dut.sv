class R #(parameter int W = 8);
  static function int f(int a); return a + W; endfunction
endclass
module top #(parameter bit E = 1) (output int r);
  if (E) begin : g
    assign r = R#(5)::f(1);
  end
endmodule
