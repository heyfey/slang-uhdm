module top(input int i, output int y, output int z);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  assign y = g(i, 2);
  always_comb z = g(i);
endmodule
