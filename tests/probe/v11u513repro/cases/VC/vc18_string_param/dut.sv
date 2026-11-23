class R #(parameter string S = "x");
  static function int f(int a); return a + S.len(); endfunction
endclass
module top(output int r);
  initial r = R#("abc")::f(1);
endmodule
