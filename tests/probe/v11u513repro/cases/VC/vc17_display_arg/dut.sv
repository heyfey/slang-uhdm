class R #(parameter int W = 8);
  static function int f(int a); return a + W; endfunction
endclass
module top;
  initial $display("%0d", R#(2)::f(1));
endmodule
