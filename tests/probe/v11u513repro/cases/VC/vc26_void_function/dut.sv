class R #(parameter int W = 8);
  static int c;
  static function void f(int a); c = a + W; endfunction
endclass
module top;
  initial R#(3)::f(1);
endmodule
