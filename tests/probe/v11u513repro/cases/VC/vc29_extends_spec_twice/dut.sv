class R #(parameter int W = 8);
  static function int f(int a); return a + W; endfunction
endclass
class D extends R#(3);
endclass
module top(output int r, output int s);
  initial begin r = R#(3)::f(1); s = R#(3)::f(2); end
endmodule
