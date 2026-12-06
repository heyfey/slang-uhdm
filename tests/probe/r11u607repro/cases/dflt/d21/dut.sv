module top(input int i, output int y);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  function automatic int h(int p);
    return g(p);
  endfunction
  always_comb y = h(i);
endmodule
