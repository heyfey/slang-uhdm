class C;
  static function int f(int a); return a + 1; endfunction
endclass
module leaf(input int i, output int r);
  assign r = C::f(i);
endmodule
module top(input int i, output int r[2]);
  for (genvar g = 0; g < 2; g++) begin : gb
    leaf u(.i(i), .r(r[g]));
  end
endmodule
