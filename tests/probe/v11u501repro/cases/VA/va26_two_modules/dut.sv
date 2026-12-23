class U;
  static function int f(int a); return a + 1; endfunction
endclass
module leaf(input int i, output int o);
  assign o = U::f(i);
endmodule
module top(input int i, output int r, output int q);
  leaf l0(.i(i), .o(r));
  leaf l1(.i(r), .o(q));
endmodule
