module top(input int i, output int y);
  function automatic int g(int p, int q = 3);
    if (p > 0) return g(p - 1);
    return q;
  endfunction
  assign y = g(2, 1);
endmodule
