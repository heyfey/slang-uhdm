class C;
  static function int f(int a); return a + 1; endfunction
endclass
module top(output int r[2]);
  for (genvar g = 0; g < 2; g++) begin : gb
    initial r[g] = C::f(g);
  end
endmodule
