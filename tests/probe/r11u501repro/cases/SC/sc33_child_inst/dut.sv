class C;
  static function int f(int a); return a + 1; endfunction
endclass
module leaf(input int i, output int r);
  always_comb r = C::f(i);
endmodule
module top(input int i, output int r);
  leaf u(.i(i), .r(r));
endmodule
