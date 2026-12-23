class C;
  static function int f(int a); return a + 1; endfunction
endclass
module leaf(input int i, output int o);
  assign o = i;
endmodule
module top(input int i, output int r);
  leaf u(.i(C::f(i)), .o(r));
endmodule
