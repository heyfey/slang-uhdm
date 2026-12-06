module top(input int i, output int y);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  always_comb y = g(i);
endmodule
