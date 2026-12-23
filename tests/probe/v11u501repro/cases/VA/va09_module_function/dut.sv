class U;
  static function int f(int a); return a ^ 5; endfunction
endclass
module top(input int i, output int r);
  function automatic int g(int x);
    return U::f(x) + 1;
  endfunction
  always_comb r = g(i);
endmodule
