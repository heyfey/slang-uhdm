module top(input int i, output int y);
  function automatic int g(int p = 1, int q = 2, int r = 3);
    return p + q + r;
  endfunction
  assign y = g(i) + i;
endmodule
