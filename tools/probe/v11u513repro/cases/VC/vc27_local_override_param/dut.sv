class R #(parameter int W = 8);
  static function int f(int a); return a + W; endfunction
endclass
module top(output int r);
  localparam int LP = 7;
  initial r = R#(LP)::f(1);
endmodule
