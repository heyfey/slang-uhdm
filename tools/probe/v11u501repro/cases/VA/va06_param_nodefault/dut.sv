class Pn #(type T = int, int N);
  static function int n(); return N; endfunction
endclass
module top(output int r);
  initial r = Pn#(.N(3))::n();
endmodule
