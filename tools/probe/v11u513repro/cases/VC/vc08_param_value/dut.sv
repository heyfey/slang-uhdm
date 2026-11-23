class R #(parameter int W = 8);
  static function int f(int a); return a + W; endfunction
endclass
module top(output int r);
  localparam int Q = R#(2)::f(1);
  initial r = Q;
endmodule
